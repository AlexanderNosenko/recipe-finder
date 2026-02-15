class AddTrigramIndexToIngredientsName < ActiveRecord::Migration[8.1]
  disable_ddl_transaction!

  def up
    add_index :ingredients, :name,
              using: :gin,
              opclass: :gin_trgm_ops,
              algorithm: :concurrently,
              name: "index_ingredients_on_name_trigram"
    remove_index :ingredients, :name, algorithm: :concurrently, name: 'index_ingredients_on_name'
  end

  def down
    remove_index :ingredients, name: "index_ingredients_on_name_trigram", algorithm: :concurrently
    add_index :ingredients, :name, algorithm: :concurrently, name: 'index_ingredients_on_name'
  end
end
