import { useRef, useEffect } from 'react'

export interface ConfirmDialogProps {
  open: boolean
  title: string
  message: string
  confirmLabel: string
  cancelLabel: string
  onConfirm: () => void
  onCancel: () => void
  variant?: 'danger' | 'default'
}

export function ConfirmDialog({
  open,
  title,
  message,
  confirmLabel,
  cancelLabel,
  onConfirm,
  onCancel,
  variant = 'default',
}: ConfirmDialogProps) {
  const cancelRef = useRef<HTMLButtonElement>(null)

  useEffect(() => {
    if (!open) return
    cancelRef.current?.focus()
  }, [open])

  if (!open) return null

  const confirmClass =
    variant === 'danger'
      ? 'bg-red-600 hover:bg-red-500 text-white'
      : 'bg-sky-500 hover:bg-sky-400 text-white'

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/60"
      role="dialog"
      aria-modal="true"
      aria-labelledby="dialog-title"
      aria-describedby="dialog-desc"
    >
      <div
        className="w-full max-w-md rounded-2xl bg-slate-800 border border-slate-600 shadow-xl p-6 space-y-6"
        onClick={(e) => e.stopPropagation()}
      >
        <h2 id="dialog-title" className="text-touch-xl font-bold text-white">
          {title}
        </h2>
        <p id="dialog-desc" className="text-touch text-slate-300">
          {message}
        </p>
        <div className="flex gap-4">
          <button
            ref={cancelRef}
            type="button"
            onClick={onCancel}
            className="flex-1 min-h-touch-lg rounded-xl border border-slate-500 bg-slate-700 text-touch font-medium text-white hover:bg-slate-600 transition"
          >
            {cancelLabel}
          </button>
          <button
            type="button"
            onClick={onConfirm}
            className={`flex-1 min-h-touch-lg rounded-xl font-medium text-touch transition ${confirmClass}`}
          >
            {confirmLabel}
          </button>
        </div>
      </div>
    </div>
  )
}
