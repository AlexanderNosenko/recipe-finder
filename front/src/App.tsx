import { BrowserRouter, Route, Routes } from "react-router"
import Header from "./components/layout/header"
import Footer from "./components/layout/footer"
import Home from "./screens/home"
import './assets/styles/App.css'


function App() {
  return (
    <BrowserRouter>
      <Header />
      <Routes>
        <Route index element={<Home />} />
      </Routes>
      <Footer />
    </BrowserRouter>
  )
}

export default App
