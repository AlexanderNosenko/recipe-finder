import { useCallback, useState } from 'react'
import { Link } from 'react-router'
import Ingredient from '../components/ingredient';
import IngredientSearch from '../components/IngredientSearch';
import type { IngredientOption } from '../components/IngredientSearch';
import Recipe from '../components/Recipe';
import { findRecipes, type RecipeItem } from '../api/recipes';

export interface IngredientItem {
  id: number;
  name: string;
}

function Wow() {
  const [ingredients, setIngedients] = useState<IngredientItem[]>([]);
  const [recipes, setRecipes] = useState<RecipeItem[]>([]);

  const addNewIngredient = (newIngredient: IngredientOption) => {
    setIngedients(prevIngredients => [...prevIngredients, { name: newIngredient.label, id: newIngredient.value }]);
  }
  const deleteIngredient = useCallback((ingredientNameToRemove: string) => {
    setIngedients(prevIngredients => {
      return prevIngredients.filter(({ name }) => name != ingredientNameToRemove)
    });
  }, [setIngedients])

  const findAndSetRecipes = async () => {
    const data = await findRecipes(ingredients.map(({ id }) => id));
    setRecipes(data);
  };

  return (
    <div style={{ display: 'flex', flexWrap: 'wrap', justifyContent: 'center', gap: '10px' }}>
      <h1>What have you got?</h1>
      <IngredientSearch onSelect={addNewIngredient} />
      <div style={{ display: 'flex', flexWrap: 'wrap', justifyContent: 'center', gap: '20px', width: '100%' }}>
        {ingredients.map((ingredient) => (
          <Ingredient key={ingredient.id} {...ingredient} onClick={deleteIngredient} />
        ))}
      </div>
      <button onClick={findAndSetRecipes}>Gimme food</button>
      <div style={{ display: 'flex', flexWrap: 'wrap', justifyContent: 'center', gap: '20px', width: '100%' }}>
        {recipes.map((recipe: RecipeItem) => <Recipe key={recipe.id} availableIngredients={ingredients} {...recipe} />)}
      </div>
      <Link style={{ width: '100%' }} to="/">Take me back now!</Link>
    </div>
  )
}

export default Wow;
