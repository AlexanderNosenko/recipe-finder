import { memo } from "react";
import type { IngredientItem } from "../api/ingredients";

interface IngredientProps extends IngredientItem {
  onDelete: (ingredient: IngredientItem) => void;
}

const Ingredient = memo(({ onDelete, ...ingredient }: IngredientProps) => {
  return (
    <div className="ingredient-pill-wrap">
      <div className="ingredient-pill">{ingredient.name}</div>
      <span className="ingredient-pill-remove" onClick={() => { onDelete(ingredient) }}>x</span>
    </div>
  )
})
export default Ingredient;
