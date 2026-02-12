class RecipiesController < ApplicationController
  def index
    # TODO: sanitise query param
    @recipes =
      if params[:ingredients].present?
        recipes = Recipe.search_by_ingredients(params[:ingredients].split(',').map(&:to_i))

        ActiveRecord::Associations::Preloader.new(
          records: recipes,
          associations: [:ingredients]
        ).call
        recipes
      else
        []
      end
  end
end
