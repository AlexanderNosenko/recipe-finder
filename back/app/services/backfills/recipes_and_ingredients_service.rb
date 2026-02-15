module Backfills
  class RecipesAndIngredientsService
    RECIPE_ATTRIBUTES = %w[
      title
      cook_time
      prep_time
      ratings
      cuisine
      category
      author
    ].freeze

    QUANTITY_VALUE_REGEX = /^[\u00BC-\u00BE\u2150-\u215E|\s|\d\.]*(\([^\)]*\))?/
    QUANTITY_UNIT_REGEX = /
      \b
      (
        packages? | cans? | bottles? |
        teaspoon(s)? | tsp |
        tablespoon(s)? | tbsp |
        cup(s)? |
        ounce | ounces | oz |
        pound(s)? | lb | lbs |
        gram(s)? | g |
        kilogram(s)? | kg |
        milliliter(s)? | ml |
        liter(s)? | l |
        pint(s)? | pt |
        quart(s)? | qt |
        gallon(s)? | gal |
        pinch | dash | log
      )
      \b
    /x
    PREPARATION_DESCRIPTION_REGEX = /(,|\(|-\s)[^,]*$/

    def call
      recipes = parsed_recipes
      progressbar(recipes.size).tap do |bar|
        recipes.each do |recipe_hash|
          bar.increment
          process_recipe(recipe_hash)
        end
      end
    end

    private

    def process_recipe(recipe_hash)
      return unless recipe_hash["ingredients"].present?

      recipe = Recipe.create!(recipe_attributes(recipe_hash))
      recipe_hash["ingredients"].each { |ingredient_text| process_ingredient(recipe, ingredient_text) }
    end

    def process_ingredient(recipe, ingredient_text)
      parsed_ingredient = parse_ingredient(ingredient_text)

      if parsed_ingredient[:name].blank?
        Rails.logger.warn "Could not extract ingredient name from: #{ingredient_text}"
        return
      end

      ingredient = Ingredient.find_or_create_by!(name: parsed_ingredient[:name].downcase)

      IngredientQuantity.create!(
        recipe: recipe,
        ingredient: ingredient,
        quantity: parsed_ingredient[:quantity],
        preparation_description: parsed_ingredient[:preparation_description],
      )
    end

    def parse_ingredient(ingredient_text)
      quantity = ingredient_text[QUANTITY_VALUE_REGEX]&.strip
      ingredient_name_with_prep = ingredient_text.gsub(QUANTITY_VALUE_REGEX, "").gsub(QUANTITY_UNIT_REGEX, "")
      preparation_description = ingredient_name_with_prep[PREPARATION_DESCRIPTION_REGEX]&.gsub(/[,\(\)]/, "")&.strip
      ingredient_name = ingredient_name_with_prep.gsub(PREPARATION_DESCRIPTION_REGEX, "").strip

      {
        name: ingredient_name,
        quantity: quantity,
        preparation_description: preparation_description
      }
    end

    def recipe_attributes(recipe_hash)
      recipe_hash.slice(*RECIPE_ATTRIBUTES).merge("image_url" => recipe_hash["image"])
    end

    def parsed_recipes
      file_path = Rails.root.join("db/seeds/recipes-en.json")
      JSON.parse(File.read(file_path))
    end

    def progressbar(total)
      ProgressBar.create(
        total: total,
        format: "%e |%B| %p%% (%c/%C)",
      )
    end
  end
end
