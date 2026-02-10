class IngredientsController < ApplicationController
	def index
    potentials_ingredients = [
      { value: 'tomato', label: 'Tomato' },
      { value: 'chocolate', label: 'Chocolate' },
      { value: 'milk', label: 'milk' }
    ]
    filtered_ingredients = potentials_ingredients.filter do |ingredient|
      ingredient[:label].downcase.include?(params[:query].to_s.downcase)
    end
    
    render json: filtered_ingredients
	end
end
