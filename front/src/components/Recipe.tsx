import type { IngredientItem } from "../api/ingredients";
import type { RecipeItem } from "../api/recipes";

type RecipeProps = RecipeItem & {
  availableIngredients: IngredientItem[];
}

const match = (ingredientName: string, availableIngredients: IngredientItem[]) => 
  availableIngredients.filter(({ name: availableIngredientName }) => ingredientName.includes(availableIngredientName)).length > 0;


function Recipe({ availableIngredients, ...recipe }: RecipeProps) {
  const imageUrl = recipe.image_url ? decodeURIComponent(recipe.image_url.substring(49)) : undefined;

  return (
    <div className="recipe-card">
      <div>{recipe.title}</div>
      <div className="recipe-image-wrap">
        <img className="recipe-image" src={imageUrl} alt={recipe.title} />
      </div>
      <div className="recipe-meta-row">
        <div>{recipe.author}</div>
        <div>⭐️{recipe.ratings}</div>
      </div>
      <div className="recipe-meta-row">
        <div>Prep:{recipe.prep_time}</div>
        <div>Cook:{recipe.cook_time}</div>
      </div>
      <div>
        {recipe.ingredients.map(({ name }, index: number) => (
          <span key={index} className="recipe-ingredient-item">
            <div className={match(name, availableIngredients) ? "recipe-ingredient-name recipe-ingredient-name--match" : "recipe-ingredient-name"}>{name}</div>
            {index < recipe.ingredients.length - 1 && ", "}
          </span>
        ))}
      </div>
    </div>
  )
}

export default Recipe;
