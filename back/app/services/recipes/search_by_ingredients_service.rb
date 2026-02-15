module Recipes
  class SearchByIngredientsService
    SIMILAR_INGREDIENTS_LIMIT = 10
    RECIPES_LIMIT = 12

    def initialize(ingredient_ids:)
      @ingredient_ids = ingredient_ids
    end

    # TODO: add main ingedient param
    def call
      Recipe.find_by_sql([ query_sql, values_sql ])
    end

    private

    attr_reader :ingredient_ids

    def query_sql
      <<~SQL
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
        LIMIT #{RECIPES_LIMIT}
      SQL
    end

    def values_sql
      ingredient_groups.flat_map do |group|
        group[:ingredient_ids].map { |id| "(#{id}, #{group[:group_id]})" }
      end.join(", ")
    end

    def ingredient_groups
      ingredients = Ingredient.where(id: ingredient_ids)
      ingredients.each_with_index.filter_map do |ingredient, group_id|
        ids = similar_ingredient_ids(ingredient)
        next if ids.empty?

        { group_id: group_id, ingredient_ids: ids }
      end
    end

    def similar_ingredient_ids(ingredient)
      Ingredient.search_by_name_stricter(ingredient.name)
                .limit(SIMILAR_INGREDIENTS_LIMIT)
                .pluck(:id)
    end
  end
end
