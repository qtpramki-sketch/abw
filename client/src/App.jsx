import { BrowserRouter as Router, Routes, Route, Outlet } from 'react-router-dom';
import Navbar from './components/Navbar';
import Footer from './components/Footer';
import Home from './pages/Home';
import Hotel from './pages/Hotel';
import Events from './pages/Events';
import GrillGames from './pages/GrillGames';
import Amenities from './pages/Amenities';
import Gallery from './pages/Gallery';
import Media from './pages/Media';
import Contact from './pages/Contact';
import SelectEvent from './pages/SelectEvent';
import EventRegistration from './pages/EventRegistration';
import TeamBio from './pages/TeamBio';
import Admin from './pages/Admin';
import './App.css';

function App() {
  return (
    <Router>
      <div className="app-container">
        <Routes>
          {/* Admin route without navbar/footer */}
          <Route path="/admin" element={<Admin />} />

          {/* Regular pages with navbar/footer */}
          <Route element={
            <>
              <Navbar />
              <Outlet />
              <Footer />
            </>
          }>
            <Route path="/" element={<Home />} />
            <Route path="/hotel" element={<Hotel />} />
            <Route path="/events" element={<Events />} />
            <Route path="/grill-games" element={<GrillGames />} />
            <Route path="/amenities" element={<Amenities />} />
            <Route path="/gallery" element={<Gallery />} />
            <Route path="/media" element={<Media />} />
            <Route path="/contact" element={<Contact />} />
            <Route path="/select-event" element={<SelectEvent />} />
            <Route path="/event-registration" element={<EventRegistration />} />
            <Route path="/team/:member" element={<TeamBio />} />
          </Route>
        </Routes>
      </div>
    </Router>
  )
}

export default App

