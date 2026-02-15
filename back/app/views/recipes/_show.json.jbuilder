json.(recipe, :title, :ratings, :author, :category, :cook_time, :prep_time, :cuisine, :image_url)
json.ingredients recipe.ingredients do |ingredient|
  json.partial! "ingredients/show", ingredient: ingredient
end