import AsyncSelect from 'react-select/async';
import type { SingleValue } from 'react-select';
import debounce from 'lodash.debounce';
import { searchIngredients } from '../api/ingredients';
import type { IngredientItem } from '../screens/wow';

export interface IngredientOption {
  label: string;
  value: number;
}

interface IngredientSearchProps {
  onSelect: (ingredient: IngredientOption) => void;
}

const styles = {
  container: (baseStyles) => ({
    ...baseStyles,
    width: '100%'
  }),
  option: (baseStyles) => ({
    ...baseStyles,
    color: 'black'
  }),
};

const mapResponseToOptions = (data: IngredientItem[]): IngredientOption[] => {
  return data.map((ingredient) => ({
    label: ingredient.name,
    value: ingredient.id,
  }));
};

const loadSuggestions = (inputValue: string, callback: (options: IngredientOption[]) => void): void => {
  searchIngredients(inputValue)
    .then((data) => callback(mapResponseToOptions(data)))
};

const debouncedLoadSuggestions = debounce(loadSuggestions, 300);

const noOptionsMessage = ({ inputValue }) =>
  inputValue.length < 2
    ? 'Type at least 2 characters'
    : 'No ingredients found';


function IngredientSearch({ onSelect }: IngredientSearchProps) {
  return (
    <AsyncSelect
      noOptionsMessage={noOptionsMessage}
      placeholder="Start typing..."
      styles={styles}
      value={null}
      loadOptions={debouncedLoadSuggestions}
      onChange={(selected: SingleValue<IngredientOption>) => {
        if (selected) {
          onSelect(selected);
        }
      }}
    />
  );
}

export default IngredientSearch;
