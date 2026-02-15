require "rails_helper"

describe IngredientsController, type: :controller do
  render_views

  describe "#index" do
    let(:query_param) { "tom" }
    let(:ingredients) do
      [
        Ingredient.new(id: 1, name: "tomato"),
        Ingredient.new(id: 2, name: "tomato paste")
      ]
    end

    before do
      allow(Ingredient).to receive(:search_by_name).with(query_param).and_return(ingredients)
    end

    it "searches ingredients by query" do
      get :index, params: { query: query_param }, format: :json

      expect(Ingredient).to have_received(:search_by_name).with(query_param)
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)).to eq(
        [
          { "id" => 1, "name" => "tomato" },
          { "id" => 2, "name" => "tomato paste" }
        ]
      )
    end
  end
end
