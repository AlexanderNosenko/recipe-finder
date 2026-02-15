import AsyncSelect from 'react-select/async';
import type { SingleValue } from 'react-select';
import { searchIngredients } from '../api/ingredients';

export interface IngredientOption {
  label: string;
  value: number;
}

// TODO: extract typing into propoper ts types
interface IngredientSearchProps {
  onSelect: (ingredient: IngredientOption) => void;
}

// TODO: Use query library?TanStack?
function IngredientSearch({ onSelect }: IngredientSearchProps) {
  const promiseOptions = (inputValue: string): Promise<IngredientOption[]> =>
    searchIngredients(inputValue);

  return (
    // TODO: extract styles
    // TODO: fix debouncing, should work out of the box
    <AsyncSelect
      noOptionsMessage={({ inputValue }) =>
        inputValue.length < 2
          ? 'Type at least 2 characters'
          : 'No ingredients found'
      }
      placeholder="Start typing..."
      styles={{
        container: (baseStyles) => ({
          ...baseStyles,
          width: '100%'
        }),
        option: (baseStyles) => ({
          ...baseStyles,
          color: 'black'
        }),
      }}
      value={null}
      loadOptions={promiseOptions}
      onChange={(selected: SingleValue<IngredientOption>) => {
        if (selected) {
          onSelect(selected);
        }
      }}
    />
  );
}

export default IngredientSearch;
