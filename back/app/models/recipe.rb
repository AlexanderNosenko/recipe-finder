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

    ingredient_groups = ingredients.each_with_index.map do |ingredient, idx|
      similar_ids = Ingredient.search_by_name_stricter(ingredient.name)
                              .limit(10)
                              .pluck(:id)

      { group_id: idx, ingredient_ids: similar_ids }
    end

    values_sql = ingredient_groups.flat_map do |group|
      group[:ingredient_ids].map do |id|
        "(#{id}, #{group[:group_id]})"
      end
    end.join(", ")


    sql = <<~SQL
      WITH ingredient_groups (ingredient_id, group_id) AS (
        VALUES #{values_sql}
      )
      SELECT
        recipes.*,
        COUNT(DISTINCT ig.group_id) AS matching_ingredients_count
      FROM recipes
      JOIN ingredient_quantities iq
        ON iq.recipe_id = recipes.id
      JOIN ingredient_groups ig
        ON ig.ingredient_id = iq.ingredient_id
      GROUP BY recipes.id
      ORDER BY matching_ingredients_count DESC, recipes.ratings DESC NULLS LAST
      LIMIT 12
    SQL

    Recipe.find_by_sql([sql, values_sql])
  end
end
