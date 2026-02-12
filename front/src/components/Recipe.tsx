function Recipe({ title, instructions }) {
  return (
    <div style={{ backgroundColor: 'lightblue', borderRadius: '10px', color: 'black', padding: '10px' }}>
      <div>{title}</div>
      <p>{instructions}</p>
    </div>
  )
}

export default Recipe;