import { BrowserRouter, Route, Routes } from "react-router"
import Header from "./components/layout/header"
import Footer from "./components/layout/footer"
import NoWow from "./screens/non-wow"
import Wow from "./screens/wow"
import './App.css'


function App() {
  return (
    <BrowserRouter>
      <Header />
      <Routes>
        <Route index element={<NoWow />} />
        <Route path="/wow" element={<Wow />} />
      </Routes>
      <Footer />
    </BrowserRouter>
  )
}

export default App
