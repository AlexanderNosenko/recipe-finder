import { useCallback, useState } from 'react'
import { Link } from 'react-router'
import Ingredient from '../components/Ingredient';
import IngredientSearch from '../components/IngredientSearch';
import Recipe from '../components/Recipe';


function Wow() {
  const [ingredients, setIngedients] = useState([]);
  const [recipies, setRecipies] = useState([]);

  const addNewIngredient = (newIngredient) => {
    setIngedients(prevIngredients => [...prevIngredients, { name: newIngredient.label, id: newIngredient.value }]);
  }
  const deleteIngredient = useCallback((ingredientNameToRemove) => {
    setIngedients(prevIngredients => {
      return prevIngredients.filter(({ name }) => name != ingredientNameToRemove)
    });
  }, [setIngedients])

  const findRecipies = () => {
    // TODO:handle array params properly
    const ingredientsIds = ingredients.map(({ id }) => id).join(',');

    return fetch('http://localhost:3000/recipies?ingredients=' + ingredientsIds)
      .then((response) => response.json())
      .then((data) => {
        if (!data.error) {
          return setRecipies(data);
        } else {
          console.error('Error fetching recipies:', data.error);
        }
      })
      .catch((error) => {
        console.error('Error fetching options:', error);
        debugger
        return [];
      });
  }

  return (
    <div style={{ display: 'flex', flexWrap: 'wrap', justifyContent: 'center', gap: '10px' }}>
      <h1>What have you got?</h1>
      <IngredientSearch onSelect={addNewIngredient} />
      <div style={{ display: 'flex', flexWrap: 'wrap', justifyContent: 'center', gap: '20px', width: '100%' }}>
        {ingredients.map((ingredient) => (
          <Ingredient key={ingredient.id} {...ingredient} onClick={deleteIngredient} />
        ))}
      </div>
      <button onClick={findRecipies}>Gimme food</button>
      <div style={{ display: 'flex', flexWrap: 'wrap', justifyContent: 'center', gap: '20px', width: '100%' }}>
        {recipies.map((recipe) => <Recipe key={recipe.id} availableIngredients={ingredients} {...recipe} />)}
      </div>
      <Link style={{ width: '100%' }} to="/">Take me back now!</Link>
    </div>
  )
}

export default Wow;
