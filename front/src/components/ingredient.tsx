import { memo } from "react";

interface IngredientProps {
  name: string;
  onClick: (name: string) => void;
}

const Ingredient = memo(({ name, onClick }: IngredientProps) => {
  return (
    <div style={{ display: 'inline-flex' }}>
      <div style={{ backgroundColor: 'pink', borderRadius: '10px', color: 'black', padding: '5px' }}>{name}</div>
      <span onClick={() => { onClick(name) }} style={{ margin: '-10px -10px 0 0', cursor: 'pointer', color: 'red' }}>x</span>
    </div>
  )
})
export default Ingredient;
