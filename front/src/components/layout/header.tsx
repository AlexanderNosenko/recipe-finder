import reactLogo from '../../assets/react.svg'
import viteLogo from '/vite.svg'

function Header() {
  return (
    <div>
      {/* href="https://vite.dev"  */}
      <a target="_blank">
        <img src={viteLogo} className="logo" alt="Vite logo" />
      </a>
      {/* href="https://react.dev" */}
      <a target="_blank">
        <img src={reactLogo} className="logo react" alt="React logo" />
      </a>
    </div>
  )
}

export default Header
