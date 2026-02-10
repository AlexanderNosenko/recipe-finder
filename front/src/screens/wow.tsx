import { useCallback, useState } from 'react'
import { Link } from 'react-router'
import Ingredient from '../components/ingredient';
import IngredientSearch from '../components/IngredientSearch';

function Wow() {
  const [ingredients, setIngedients] = useState([]);

  const addNewIngredient = (newIngredient) => {
    setIngedients(prevIngredients => [...prevIngredients, { name: newIngredient.label, id: crypto.randomUUID() }]);
  }
  const deleteIngredient = useCallback((ingredientNameToRemove) => {
    setIngedients(prevIngredients => {
      return prevIngredients.filter(({ name }) => name != ingredientNameToRemove)
    });
  }, [setIngedients])


  return (
    <div style={{ display: 'flex', flexWrap: 'wrap', justifyContent: 'center', gap: '10px' }}>
      <h1>What have you got?</h1>
      <IngredientSearch onSelect={addNewIngredient} />
      <div style={{ display: 'flex', flexWrap: 'wrap', justifyContent: 'center', gap: '20px', width: '100%' }}>
        {ingredients.map((ingredient) => (
          <Ingredient key={ingredient.id} {...ingredient} onClick={deleteIngredient} />
        ))}
      </div>

      <Link style={{ width: '100%' }} to="/">Take me back now!</Link>
    </div>
  )
}

export default Wow;
