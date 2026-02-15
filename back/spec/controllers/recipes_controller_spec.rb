require "rails_helper"

describe RecipesController, type: :controller do
  render_views

  describe "#index" do
    let(:ingredient) { Ingredient.create!(name: "tomato") }
    let(:recipe) do
      Recipe.create!(
        title: "Tomato Soup",
        ratings: 4.7,
        author: "Chef",
        category: "Soup",
        cook_time: 30,
        prep_time: 10,
        cuisine: "Italian",
        image_url: "https://example.com/soup.jpg"
      )
    end
    let!(:ingredient_quantity) { IngredientQuantity.create!(recipe: recipe, ingredient: ingredient) }

    it "searches recipes by ingredient ids and returns json" do
      service = instance_double(Recipes::SearchByIngredientsService, call: [ recipe ])
      allow(Recipes::SearchByIngredientsService).to receive(:new).and_return(service)

      get :index, params: { ingredients: "1,2,1,abc,-7" }, format: :json

      expect(Recipes::SearchByIngredientsService).to have_received(:new).with(ingredient_ids: [ 1, 2 ])
      expect(service).to have_received(:call)
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)).to eq(
        [
          {
            "title" => "Tomato Soup",
            "ratings" => 4.7,
            "author" => "Chef",
            "category" => "Soup",
            "cook_time" => 30,
            "prep_time" => 10,
            "cuisine" => "Italian",
            "image_url" => "https://example.com/soup.jpg",
            "ingredients" => [
              { "id" => ingredient.id, "name" => ingredient.name }
            ]
          }
        ]
      )
    end

    context 'when no ingredients are passed' do
      it "returns an empty array and does not call the service" do
        allow(Recipes::SearchByIngredientsService).to receive(:new)

        get :index, format: :json

        expect(Recipes::SearchByIngredientsService).not_to have_received(:new)
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq([])
      end
    end
  end
end
