module Backfills
  class RecipesAndIngredientsService
    def call
      file_path = Rails.root.join("tmp/recipes-en.json")
      file = File.read(file_path)
      recipes_data = JSON.parse(file)

      progressbar = ProgressBar.create(
        total: recipes_data.size,
        format: "%e |%B| %p%% (%c/%C)",
      )

      recipes_data.each do |recipe_hash|
        progressbar.increment
        next unless recipe_hash["ingredients"].present?

        recipe_params = recipe_hash.slice("title", "cook_time", "prep_time", "ratings", "cuisine", "category", "author")
        recipe_params["image_url"] = recipe_hash["image"]

        recipe = Recipe.create!(recipe_params)

        recipe_hash["ingredients"].each do |ingredient_text|
          quantity_value_regex = /^[\u00BC-\u00BE\u2150-\u215E|\s|\d\.]*(\([^\)]*\))?/
          quantity_unit_regex = /
            \b                      # word boundary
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
          preparation_description_regex = /(,|\(|-\s)[^,]*$/

          # extract quantity and preparation description
          quantity = ingredient_text[quantity_value_regex]&.strip

          # derive ingredient name by removing quantity, units and preparation notes
          ingredient_name_with_preparation_description = ingredient_text.gsub(quantity_value_regex, "")
                                       &.gsub(quantity_unit_regex, "")

          preparation_description = ingredient_name_with_preparation_description[preparation_description_regex]&.gsub(/[,\(\)]/, "")&.strip

          ingredient_name = ingredient_name_with_preparation_description
                                       &.gsub(preparation_description_regex, "")
                                       &.strip

          if ingredient_name.blank?
            Rails.logger.warn "Could not extract ingredient name from: #{ingredient_text}"
            next
          end

          ingredient = Ingredient.find_or_create_by!(name: ingredient_name.downcase)

          IngredientQuantity.create!(
            recipe: recipe,
            ingredient: ingredient,
            quantity: quantity,
            preparation_description: preparation_description
          )
        end
      end
    end
  end
end
