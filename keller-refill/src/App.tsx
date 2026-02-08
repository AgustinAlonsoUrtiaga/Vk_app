import { useState, useEffect } from 'react'
import { HashRouter, Routes, Route, NavLink } from 'react-router-dom'
import { RefillNow } from '@/pages/RefillNow'
import { AddKeller } from '@/pages/AddKeller'

const navItems = [
  { path: '/', label: 'Rellenar ahora', icon: '📦' },
  { path: '/agregar', label: 'Agregar al Keller', icon: '➕' },
]

function NavSidebar() {
  return (
    <nav
      className="fixed left-0 top-0 bottom-0 w-20 lg:w-24 flex flex-col items-center py-6 gap-4 bg-slate-800/95 border-r border-slate-600 z-40"
      aria-label="Navegación principal"
    >
      <div className="text-touch font-bold text-sky-400 mb-2">Keller</div>
      {navItems.map(({ path, label, icon }) => (
        <NavLink
          key={path}
          to={path}
          end={path === '/'}
          className={({ isActive }) =>
            `flex flex-col items-center justify-center min-h-[4rem] min-w-[4rem] rounded-xl text-touch transition ${
              isActive
                ? 'bg-sky-500/20 text-sky-400 border border-sky-500/40'
                : 'text-slate-400 hover:bg-slate-700 hover:text-white'
            }`
          }
        >
          <span className="text-2xl" aria-hidden>{icon}</span>
          <span className="text-xs mt-1 font-medium hidden lg:block text-center leading-tight">
            {label}
          </span>
        </NavLink>
      ))}
    </nav>
  )
}

function NavBottom() {
  return (
    <nav
      className="fixed bottom-0 left-0 right-0 flex items-center justify-around min-h-[4.5rem] bg-slate-800/95 border-t border-slate-600 z-40 safe-area-pb"
      aria-label="Navegación principal"
    >
      {navItems.map(({ path, label, icon }) => (
        <NavLink
          key={path}
          to={path}
          end={path === '/'}
          className={({ isActive }) =>
            `flex flex-col items-center justify-center flex-1 min-h-[4.5rem] text-touch transition ${
              isActive ? 'text-sky-400 font-semibold' : 'text-slate-400'
            }`
          }
        >
          <span className="text-xl" aria-hidden>{icon}</span>
          <span className="text-xs mt-0.5">{label}</span>
        </NavLink>
      ))}
    </nav>
  )
}

export function App() {
  const [width, setWidth] = useState(
    typeof window !== 'undefined' ? window.innerWidth : 1024
  )
  useEffect(() => {
    const w = window
    const onResize = () => setWidth(w.innerWidth)
    w.addEventListener('resize', onResize)
    return () => w.removeEventListener('resize', onResize)
  }, [])
  const useSidebar = width >= 900

  return (
    <HashRouter>
      <div className="min-h-dvh flex">
        {useSidebar && <NavSidebar />}
        <main
          className={`flex-1 ${useSidebar ? 'pl-20 lg:pl-24' : 'pb-24'}`}
          id="main-content"
        >
          <Routes>
            <Route path="/" element={<RefillNow />} />
            <Route path="/agregar" element={<AddKeller />} />
          </Routes>
        </main>
        {!useSidebar && <NavBottom />}
      </div>
    </HashRouter>
  )
}
