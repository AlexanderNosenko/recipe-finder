import type { IngredientItem } from '../screens/wow';

const BASE_URL = import.meta.env.VITE_API_URL || '';

interface ApiError {
  error: string;
}

export interface RecipeItem {
  id: number;
  title: string;
  image_url: string | null;
  author: string;
  ratings: number;
  prep_time: string;
  cook_time: string;
  ingredients: IngredientItem[];
}

export const findRecipies = async (
  ingredientIds: number[],
): Promise<RecipeItem[]> => {
  try {
    // TODO:handle array params properly
    const ingredients = ingredientIds.join(',');
    const response = await fetch(`${BASE_URL}/recipies?ingredients=${ingredients}`);
    const data = (await response.json()) as RecipeItem[] | ApiError;

    if (Array.isArray(data)) {
      return data;
    }

    console.error('Error fetching recipies:', data.error);
    return [];
  } catch (error) {
    console.error('Error fetching recipies:', error);
    return [];
  }
};
