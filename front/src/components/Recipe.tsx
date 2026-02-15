interface Ingredient {
  name: string;
}

interface RecipeProps {
  id: number;
  title: string;
  image_url: string | null;
  author: string;
  ratings: number;
  prep_time: string;
  cook_time: string;
  ingredients: Ingredient[];
  availableIngredients: Ingredient[];
}

function Recipe({ availableIngredients, ...recipe }: RecipeProps) {
  const imageUrl = recipe.image_url ? decodeURIComponent(recipe.image_url.substring(49)) : undefined;

  return (
    <div style={{ display: 'flex', flexDirection: 'column', backgroundColor: 'lightblue', borderRadius: '10px', color: 'black', padding: '10px', width: '30%' }}>
      <div>{recipe.title}</div>
      <div style={{ height: '160px' }}>
        <img style={{ height: '160px' }} src={imageUrl} alt={recipe.title} />
      </div>
      <div style={{ display: 'flex', justifyContent: 'space-between' }}>
        <div>{recipe.author}</div>
        <div>⭐️{recipe.ratings}</div>
      </div>
      <div style={{ display: 'flex', justifyContent: 'space-between' }}>
        <div>Prep:{recipe.prep_time}</div>
        <div>Cook:{recipe.cook_time}</div>
      </div>
      <div>
        {/* {recipe.ingredients.map(({ name }) => name).join(', ')} */}
        {recipe.ingredients.map(({ name }, index: number) => {
          const match = availableIngredients.filter(({ name: availableIngredientName }) => name.includes(availableIngredientName)).length > 0;

          return (
            <span key={index} style={{display: 'inline-flex'}}>
              <div style={{ color: match ? 'red' : 'black' }}>{name}</div>
              {index < recipe.ingredients.length - 1 && ", "}
            </span>
          )
        })}
      </div>
    </div>
  )
}

export default Recipe;
