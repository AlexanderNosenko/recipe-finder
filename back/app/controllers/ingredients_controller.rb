class IngredientsController < ApplicationController
  def index
    # TODO: sanitise query param
    # TODO: add trigram index on ingredients.name
    @ingredients =
      if params[:query].present?
        Ingredient.search_by_name(params[:query])
      else
        []
      end
  end
end
