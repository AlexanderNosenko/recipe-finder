namespace :backfills do
  desc "Backfills recipes and ingredients (delegates to service)"
  task recipes_and_ingredients: :environment do
    Backfills::RecipesAndIngredientsService.new.call
  end
end
