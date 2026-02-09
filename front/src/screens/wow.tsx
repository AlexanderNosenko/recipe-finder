import { useCallback, useState } from 'react'
import { Link } from 'react-router'
import Ingredient from '../components/ingredient';


function Wow() {
  const [ingredients, setIngedients] = useState([]);
  const [newIngredientName, setNewIngredientName] = useState("");

  const addNewIngredient = () => {
    setIngedients(prevIngredients => [...prevIngredients, { name: newIngredientName, id: crypto.randomUUID() }]);
    setNewIngredientName('')
  }
  const deleteIngredient = useCallback((ingredientNameToRemove) => {
    setIngedients(prevIngredients => {
      return prevIngredients.filter(({ name }) => name != ingredientNameToRemove)
    });
  }, [setIngedients])

  return (
    <div style={{ display: 'flex', flexWrap: 'wrap', justifyContent: 'center', gap: '10px' }}>
      <input value={newIngredientName} onChange={({ target: { value } }) => { setNewIngredientName(value) }} />
      <button onClick={addNewIngredient}>Add</button>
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
