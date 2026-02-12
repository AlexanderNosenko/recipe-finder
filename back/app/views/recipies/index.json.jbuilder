# frozen_string_literal: true

json.array! @recipes, partial: "recipies/show", as: :recipe
