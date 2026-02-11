import AsyncSelect from 'react-select/async';

// TODO: extract typing into propoper ts types
interface IngredientSearchProps {
  onSelect: (ingredient: { label: string; value: string }) => void;
}

const mapResponseToOptions = (data: { name: string, id: number }[]) => {
  return data.map((ingredient) => ({
    label: ingredient.name,
    value: ingredient.id
  }));
}
// TODO: extract fetching logic into api service
// TODO: Use query library?TanStack?
function IngredientSearch({ onSelect }: IngredientSearchProps) {
  const promiseOptions = (inputValue: string) => {
    return fetch('http://localhost:3000/ingredients?query=' + inputValue)
      .then((response) => response.json())
      .then((data) => {
        console.log('Fetched options:', mapResponseToOptions(data));
        return mapResponseToOptions(data);
      })
      .catch((error) => {
        console.error('Error fetching options:', error);
        return [];
      });
  };

  return (
    // TODO: extract styles
    // TODO: fix debouncing, should work out of the box
    <AsyncSelect
      debounceTimeout={500}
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
      onChange={onSelect}
    />
  );
}

export default IngredientSearch;
