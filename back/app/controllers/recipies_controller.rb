class RecipiesController < ApplicationController
  def index
    # TODO: sanitise query param
    @recipes =
      if params[:ingredients].present?
        Recipe.search_by_ingredients(params[:ingredients].split(',').map(&:to_i))
      else
        []
      end
  end
end
