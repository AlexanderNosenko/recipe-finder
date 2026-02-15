require "rails_helper"

describe Recipes::SearchByIngredientsService, type: :service do
  let!(:tomato) { Ingredient.create!(name: "tomato") }
  let!(:tomatillo) { Ingredient.create!(name: "tomatillo") }
  let!(:potato) { Ingredient.create!(name: "potato") }
  let!(:onion) { Ingredient.create!(name: "onion") }

  before do
    allow(Ingredient).to receive(:search_by_name_stricter).with("tomato")
      .and_return(Ingredient.where(id: [ tomato.id, tomatillo.id ]))
    allow(Ingredient).to receive(:search_by_name_stricter).with("potato")
      .and_return(Ingredient.where(id: [ potato.id ]))
  end

  def create_recipe_with_ingredients(title:, ratings:, ingredients:)
    recipe = Recipe.create!(title: title, ratings: ratings)
    ingredients.each do |ingredient|
      IngredientQuantity.create!(recipe: recipe, ingredient: ingredient)
    end
    recipe
  end

  it "returns recipes ordered by matching ingredient groups then ratings" do
    recipe_two_groups = create_recipe_with_ingredients(
      title: "two-groups",
      ratings: 4.0,
      ingredients: [ tomato, potato ]
    )
    recipe_one_group_high_rating = create_recipe_with_ingredients(
      title: "one-group-high",
      ratings: 5.0,
      ingredients: [ tomatillo ]
    )
    recipe_one_group_lower_rating = create_recipe_with_ingredients(
      title: "one-group-low",
      ratings: 3.0,
      ingredients: [ tomato ]
    )
    recipe_one_group_nil_rating = create_recipe_with_ingredients(
      title: "one-group-nil",
      ratings: nil,
      ingredients: [ potato ]
    )
    create_recipe_with_ingredients(
      title: "unmatched",
      ratings: 4.9,
      ingredients: [ onion ]
    )

    results = described_class.new(ingredient_ids: [ tomato.id, potato.id ]).call

    expect(results.map(&:id)).to eq(
      [
        recipe_two_groups.id,
        recipe_one_group_high_rating.id,
        recipe_one_group_lower_rating.id,
        recipe_one_group_nil_rating.id
      ]
    )
  end

  it "limits results to 12 recipes" do
    matching_recipes = 13.times.map do |idx|
      create_recipe_with_ingredients(
        title: "matching-#{idx}",
        ratings: idx / 10.0,
        ingredients: [ tomato ]
      )
    end

    results = described_class.new(ingredient_ids: [ tomato.id ]).call

    expect(results.size).to eq(12)
    expect(results.map(&:id)).to eq(matching_recipes.last(12).reverse.map(&:id))
  end
end
