# frozen_string_literal: true

json.array! @ingredients, partial: "ingredients/show", as: :ingredient
