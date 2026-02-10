import AsyncSelect from 'react-select/async';

interface IngredientSearchProps {
  onSelect: (ingredient: { label: string; value: string }) => void;
}

function IngredientSearch({ onSelect }: IngredientSearchProps) {
  const promiseOptions = (inputValue: string) => {
    return fetch('http://localhost:3000/ingredients?query=' + inputValue)
      .then((response) => response.json())
      .then((data) => {
        console.log('Fetched options:', data);
        return data;
      })
      .catch((error) => {
        console.error('Error fetching options:', error);
        return [];
      });
  };

  return (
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
