namespace :backfills do
  desc "Backfills recipies and ingedients (delegates to service)"
  task recipies_and_ingredients: :environment do
    Backfills::RecipesAndIngredientsService.new.call
  end
end
