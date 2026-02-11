class IngredientQuantity < ApplicationRecord
  belongs_to :recipe
  belongs_to :ingredient

  validates :recipe_id, :ingredient_id, presence: true
  validates :quantity, length: { maximum: 255 }, allow_nil: true
  validates :preparation_description, length: { maximum: 1000 }, allow_nil: true
end
