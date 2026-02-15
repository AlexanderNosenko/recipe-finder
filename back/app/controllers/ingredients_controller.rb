class IngredientsController < ApplicationController
  MAX_QUERY_LENGTH = 100

  def index
    @ingredients = ingredient_name.present? ? Ingredient.search_by_name(ingredient_name) : []
  end

  private

  def ingredient_name
    params[:query].to_s.squish.first(MAX_QUERY_LENGTH)
  end
end
