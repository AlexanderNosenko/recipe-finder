class Ingredient < ApplicationRecord
  has_many :ingredient_quantities, dependent: :destroy
  has_many :recipes, through: :ingredient_quantities

  validates :name, presence: true
end
