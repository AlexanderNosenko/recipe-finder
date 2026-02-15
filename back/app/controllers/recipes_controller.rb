class RecipesController < ApplicationController
  MAX_INGREDIENT_IDS = 30

  def index
    @recipes =
      if ingredient_ids.any?
        recipes = Recipes::SearchByIngredientsService.new(ingredient_ids: ingredient_ids).call

        ActiveRecord::Associations::Preloader.new(
          records: recipes,
          associations: [:ingredients]
        ).call
        recipes
      else
        []
      end
  end

  private

  def ingredient_ids
    params[:ingredients].to_s.split(",")
      .map(&:to_i)
      .select(&:positive?)
      .uniq
      .first(MAX_INGREDIENT_IDS)
  end
end
