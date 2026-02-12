json.(recipe, :title, :ratings, :author, :category, :cook_time, :prep_time, :cuisine, :image_url)
json.ingredients recipe.ingredients.map do |ingredient|
  json.(ingredient, :name)
end