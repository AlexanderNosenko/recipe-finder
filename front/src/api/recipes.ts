import { BASE_URL } from "../constants";
import type { IngredientItem } from "./ingredients";

export type RecipeItem = {
  id: number;
  title: string;
  image_url: string | null;
  author: string;
  ratings: number;
  prep_time: string;
  cook_time: string;
  ingredients: IngredientItem[];
}

// TODO: handle array params in rails convention way?

export const findRecipes = async (
  ingredientIds: number[],
): Promise<RecipeItem[]> => {
  try {
    const ingredients = ingredientIds.join(',');
    const response = await fetch(`${BASE_URL}/recipes?ingredients=${ingredients}`);

    return (await response.json()) as RecipeItem[];
  } catch (error) {
    console.error('Error fetching recipes:', error);
    return [];
  }
};
