import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import '@fontsource-variable/fraunces/full.css'
import './index.css'
import './transitions.css'
import App from './App'
// Früh laden, damit der Installations-Dialog (Android/Chrome) nicht verpasst wird
import './lib/push'

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <App />
  </StrictMode>,
)
