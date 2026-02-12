class Recipe < ApplicationRecord
  has_many :ingredient_quantities, dependent: :destroy
  has_many :ingredients, through: :ingredient_quantities

  validates :title, presence: true
  validates :cook_time, :prep_time,
            numericality: { only_integer: true, greater_than_or_equal_to: 0 }, allow_nil: true
  validates :ratings,
            numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }, allow_nil: true


  def self.search_by_ingredients(ingredient_ids)
    ingredients = Ingredient.where(id: ingredient_ids)
    similar_ingredient_ids = ingredients.reduce(ingredient_ids) do |acc, ingredient|
      acc + Ingredient.search_by_name(ingredient.name).limit(20).pluck(:id)
    end

    ids = joins(:ingredient_quantities)
      .select("recipes.id, COUNT(DISTINCT ingredient_quantities.ingredient_id) AS matching_ingredients_count")
      .where("ingredient_quantities.ingredient_id IN (?)", similar_ingredient_ids)
      .group("recipes.id")
      .order("matching_ingredients_count DESC, recipes.ratings DESC NULLS LAST")
      .limit(10)
      .map(&:id)
    Recipe.where(id: ids)
  end
end
