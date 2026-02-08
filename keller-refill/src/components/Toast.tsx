import { useEffect } from 'react'

export interface ToastProps {
  message: string
  onClose: () => void
  duration?: number
}

export function Toast({ message, onClose, duration = 3000 }: ToastProps) {
  useEffect(() => {
    const t = setTimeout(onClose, duration)
    return () => clearTimeout(t)
  }, [onClose, duration])

  return (
    <div
      className="fixed bottom-6 left-1/2 -translate-x-1/2 z-50 px-6 py-4 min-h-touch-lg rounded-xl bg-slate-700 text-white text-touch-lg font-medium shadow-lg border border-slate-600"
      role="status"
      aria-live="polite"
    >
      {message}
    </div>
  )
}
