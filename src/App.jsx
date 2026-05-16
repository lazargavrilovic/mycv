import React from 'react'
import About from './pages/About'
import Experience from './pages/Experience'
import Certificates from './pages/Certificates'

export default function App() {
  const [page, setPage] = React.useState('about')

  return (
    <div className="container">
      <header>
        <h1>Lazar Gavrilovic — Security Engineer</h1>
        <nav>
          <button onClick={() => setPage('about')}>About</button>
          <button onClick={() => setPage('experience')}>Experience</button>
          <button onClick={() => setPage('certificates')}>Certificates</button>
        </nav>
      </header>
      <main>
        {page === 'about' && <About />}
        {page === 'experience' && <Experience />}
        {page === 'certificates' && <Certificates />}
      </main>
      <footer>
        <small>&copy; 2025 Lazar Gavrilovic. All rights reserved.</small>
      </footer>
    </div>
  )
}
