require "rails_helper"

describe Backfills::RecipesAndIngredientsService, type: :service do
  describe "#call" do
    subject(:service) { described_class.new }

    let(:sample_recipe_data) do
      [
        {
          "title" => "Chocolate Cake",
          "cook_time" => 30,
          "prep_time" => 15,
          "ratings" => 4.5,
          "cuisine" => "Dessert",
          "category" => "Cakes",
          "author" => "Jane Doe",
          "image" => "https://example.com/cake.jpg",
          "ingredients" => [ "2 cups all-purpose flour", "1 cup sugar" ]
        }
      ]
    end

    before do
      allow(File).to receive(:read).and_return(JSON.generate(sample_recipe_data))
      allow_any_instance_of(described_class).to receive(:progressbar).and_return(double(increment: nil))
    end

    it "creates recipes with all attributes and associated ingredients and quantities" do
      expect {
        service.call
      }.to change(Recipe, :count).by(1)
       .and change(Ingredient, :count).by(2)
       .and change(IngredientQuantity, :count).by(2)

      recipe = Recipe.last
      expect(recipe.title).to eq("Chocolate Cake")
      expect(recipe.cook_time).to eq(30)
      expect(recipe.prep_time).to eq(15)
      expect(recipe.ratings).to eq(4.5)
      expect(recipe.cuisine).to eq("Dessert")
      expect(recipe.category).to eq("Cakes")
      expect(recipe.author).to eq("Jane Doe")
      expect(recipe.image_url).to eq("https://example.com/cake.jpg")

      IngredientQuantity.all.each do |iq|
        expect(iq.recipe_id).to eq(recipe.id)
        expect([['all-purpose flour', '2'], ['sugar', '1']]).to include([iq.ingredient.name, iq.quantity])
      end
    end

    context "with complex ingredients" do
      it "extracts correct parameters" do
        recipe_data = [
          {
            "title" => "Complex Recipe",
            "ingredients" => [
              "1 onion, diced",
              "2 cups lettuce (chopped)",
              "½ cup SUGAR",
              "¾ (1 kg) packages flour",
              "2 tablespoons butter",
              "1 teaspoon salt",
              "3 cups water"
            ]
          }
        ]

        allow(File).to receive(:read).and_return(JSON.generate(recipe_data))

        expect {
          service.call
        }.to change(Ingredient, :count).by(7)
         .and change(IngredientQuantity, :count).by(7)

        ingredient_names = Ingredient.pluck(:name)
        expect(ingredient_names).to contain_exactly(
          "onion", "lettuce", "sugar", "flour", "butter", "salt", "water"
        )

        quantities = IngredientQuantity.all.to_a
        expect(quantities.map(&:quantity)).to eq(["1", "2", "½", "¾", "2", "1", "3"])
       
        expect(Ingredient.find_by(name: "butter")).to be_present
        expect(Ingredient.find_by(name: "salt")).to be_present
        expect(Ingredient.find_by(name: "water")).to be_present

        descriptions = quantities.map(&:preparation_description).compact
        expect(descriptions).to eq(["diced", "chopped"])
      end

      context 'with invalid ingredient patterns' do
        let(:sample_recipe_data) do
          [
            {
              "title" => "Edge Cases",
              "ingredients" => [ "2 cups", "tbsp", "salt", " ", "½ cup (peeled)" ]
            }
          ]
        end

        it "handles edge cases with invalid ingredient names" do
          expect {
            service.call
          }.to change(Ingredient, :count).by(1)  # Only "salt" is valid
          .and change(IngredientQuantity, :count).by(1)

          expect(Ingredient.pluck(:name)).to include("salt")
        end
      end
    end
  end
end
