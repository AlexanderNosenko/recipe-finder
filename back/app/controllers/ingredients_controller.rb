class IngredientsController < ApplicationController
  def index
    # TODO: sanitise query param
    # TODO: add trigram index on ingredients.name
    @ingredients = Ingredient.search_by_name(params[:query])
  end
end
