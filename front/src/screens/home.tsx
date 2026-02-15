import { useCallback, useState } from 'react'
import Ingredient from '../components/Ingredient';
import IngredientSearch from '../components/IngredientSearch';
import type { IngredientOption } from '../components/IngredientSearch';
import Recipe from '../components/Recipe';
import { findRecipes, type RecipeItem } from '../api/recipes';
import type { IngredientItem } from '../api/ingredients';

function Home() {
  const [ingredients, setIngedients] = useState<IngredientItem[]>([]);
  const [recipes, setRecipes] = useState<RecipeItem[]>([]);

  const addNewIngredient = useCallback((newIngredient: IngredientOption) => {
    setIngedients(prevIngredients => [...prevIngredients, { name: newIngredient.label, id: newIngredient.value }]);
  }, [setIngedients]);

  const deleteIngredient = useCallback((ingredient: IngredientItem) => {
    setIngedients(prevIngredients => {
      return prevIngredients.filter(({ id }) => id != ingredient.id)
    });
  }, [setIngedients])

  const findAndSetRecipes = useCallback(async () => {
    const data = await findRecipes(ingredients.map(({ id }) => id));
    setRecipes(data);
  }, [ingredients]);

  return (
    <div className="home-page">
      <h1>What have you got?</h1>
      <IngredientSearch onSelect={addNewIngredient} />
      <div className="home-grid">
        {ingredients.map((ingredient) => (
          <Ingredient key={ingredient.id} {...ingredient} onDelete={deleteIngredient} />
        ))}
      </div>
      <button className="get-recipes-button mb-20" onClick={findAndSetRecipes}>Gimme food</button>
      <div className="home-grid">
        {recipes.map((recipe: RecipeItem) => (
          <Recipe key={recipe.id} availableIngredients={ingredients} {...recipe} />
        ))}
      </div>
    </div>
  )
}

export default Home;
