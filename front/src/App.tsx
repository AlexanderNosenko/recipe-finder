import { BrowserRouter, Route, Routes } from "react-router"
import Header from "./components/header"
import Footer from "./components/footer"
import NoWow from "./screens/non-wow"
import './App.css'

function App() {
  return (
    <BrowserRouter>
      <Header/>
      <Routes>
        <Route index element={<NoWow />} />
      </Routes>
      <Footer/>
    </BrowserRouter>
  )
}

export default App
