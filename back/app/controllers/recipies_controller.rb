class RecipiesController < ApplicationController
  def index
    # TODO: sanitise query param
    @recipes =
      if params[:ingredients].present?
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
    params[:ingredients].split(',').map(&:to_i)
  end
end
