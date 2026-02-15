import type { IngredientItem } from '../screens/wow';

const BASE_URL = import.meta.env.VITE_API_URL || '';

// TODO: Use query library?TanStack?
export const searchIngredients = async (
  query: string,
): Promise<IngredientItem[]> => {
  try {
    const response = await fetch(`${BASE_URL}/ingredients?query=${query}`);
    
    return (await response.json()) as IngredientItem[];
  } catch (error) {
    console.error('Error fetching options:', error);
    return Promise.resolve([]);
  }
};

