class Recipe < ApplicationRecord
  has_many :ingredient_quantities, dependent: :destroy
  has_many :ingredients, through: :ingredient_quantities

  validates :title, presence: true
  validates :cook_time, :prep_time,
            numericality: { only_integer: true, greater_than_or_equal_to: 0 }, allow_nil: true
  validates :ratings,
            numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }, allow_nil: true
end
