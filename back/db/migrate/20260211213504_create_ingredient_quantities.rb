class CreateIngredientQuantities < ActiveRecord::Migration[6.1]
  def change
    create_table :ingredient_quantities do |t|
      t.references :recipe, null: false, foreign_key: true
      t.references :ingredient, null: false, foreign_key: true
      t.string :quantity
      t.string :preparation_description

      t.timestamps
    end
  end
end
