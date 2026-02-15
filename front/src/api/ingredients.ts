import type { IngredientOption } from '../components/IngredientSearch';
import type { IngredientItem } from '../screens/wow';

const BASE_URL = import.meta.env.VITE_API_URL || '';

const mapResponseToOptions = (data: IngredientItem[]): IngredientOption[] => {
  return data.map((ingredient) => ({
    label: ingredient.name,
    value: ingredient.id,
  }));
};

export const searchIngredients = async (
  query: string,
): Promise<IngredientOption[]> => {
  try {
    const response = await fetch(`${BASE_URL}/ingredients?query=${query}`);
    const data = (await response.json()) as IngredientItem[];

    return mapResponseToOptions(data);
  } catch (error) {
    console.error('Error fetching options:', error);
    return [];
  }
};
