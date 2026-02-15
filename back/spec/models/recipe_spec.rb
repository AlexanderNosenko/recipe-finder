require "rails_helper"

describe Recipe, type: :model do
  describe ".search_by_ingredients" do
    it "delegates to Recipes::SearchByIngredientsService" do
      service = instance_double(Recipes::SearchByIngredientsService, call: [])
      ingredient_ids = [ 1, 2 ]

      allow(Recipes::SearchByIngredientsService).to receive(:new)
        .with(ingredient_ids: ingredient_ids)
        .and_return(service)

      described_class.search_by_ingredients(ingredient_ids)

      expect(service).to have_received(:call)
    end
  end
end
