class Ingredient < ApplicationRecord
  include PgSearch::Model

  has_many :ingredient_quantities, dependent: :destroy
  has_many :recipes, through: :ingredient_quantities

  validates :name, presence: true


  pg_search_scope :search_by_name,
    against: :name,
    using: {
      trigram: {
        threshold: 0.3
      }
    }
end
