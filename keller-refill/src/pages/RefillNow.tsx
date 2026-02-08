import { useState, useCallback, useEffect } from 'react'
import { supabase } from '@/lib/supabaseClient'
import type { RefillNowRow } from '@/lib/types'
import { RefillCard } from '@/components/RefillCard'
import { ConfirmDialog } from '@/components/ConfirmDialog'
import { Toast } from '@/components/Toast'

type Status = 'idle' | 'loading' | 'error' | 'success'

export function RefillNow() {
  const [items, setItems] = useState<RefillNowRow[]>([])
  const [status, setStatus] = useState<Status>('loading')
  const [errorMessage, setErrorMessage] = useState<string | null>(null)
  const [confirmEan, setConfirmEan] = useState<string | null>(null)
  const [markingEan, setMarkingEan] = useState<string | null>(null)
  const [toast, setToast] = useState<string | null>(null)

  const fetchRefillNow = useCallback(async () => {
    setStatus('loading')
    setErrorMessage(null)
    const { data, error } = await supabase.from('refill_now').select('*')
    if (error) {
      setStatus('error')
      setErrorMessage(error.message)
      return
    }
    setItems((data as RefillNowRow[]) ?? [])
    setStatus('success')
  }, [])

  useEffect(() => {
    fetchRefillNow()
  }, [fetchRefillNow])

  const handleMarkFilled = (ean: string) => {
    setConfirmEan(ean)
  }

  const handleConfirmFilled = async () => {
    if (!confirmEan) return
    setMarkingEan(confirmEan)
    const { error } = await supabase.from('keller_items').delete().eq('ean', confirmEan)
    setConfirmEan(null)
    setMarkingEan(null)
    if (error) {
      setToast(`Error: ${error.message}`)
      return
    }
    setToast('Producto marcado como rellenado')
    await fetchRefillNow()
  }

  const handleCancelConfirm = () => {
    setConfirmEan(null)
  }

  if (status === 'loading') {
    return (
      <div className="flex flex-col items-center justify-center min-h-[50vh] p-8">
        <p className="text-touch-xl text-slate-400">Cargando…</p>
      </div>
    )
  }

  if (status === 'error') {
    return (
      <div className="flex flex-col items-center justify-center min-h-[50vh] p-8 text-center">
        <p className="text-touch-xl text-red-400 mb-4">Error al cargar</p>
        <p className="text-touch text-slate-400 mb-6">{errorMessage ?? 'Error desconocido'}</p>
        <button
          type="button"
          onClick={fetchRefillNow}
          className="min-h-touch-lg px-8 rounded-xl bg-sky-500 hover:bg-sky-400 text-white font-semibold text-touch"
        >
          Reintentar
        </button>
      </div>
    )
  }

  if (items.length === 0) {
    return (
      <div className="flex flex-col items-center justify-center min-h-[50vh] p-8 text-center">
        <p className="text-touch-2xl font-bold text-slate-300 mb-2">
          No hay productos para rellenar
        </p>
        <p className="text-touch text-slate-500">
          Cuando haya items con vendidos ≥ Keller, aparecerán aquí.
        </p>
      </div>
    )
  }

  return (
    <div className="p-4 md:p-6 space-y-6">
      <h1 className="text-touch-2xl font-bold text-white">Rellenar ahora</h1>
      <ul className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
        {items.map((item) => (
          <li key={item.ean}>
            <RefillCard
              item={item}
              onMarkFilled={() => handleMarkFilled(item.ean)}
              isMarking={markingEan === item.ean}
            />
          </li>
        ))}
      </ul>

      <ConfirmDialog
        open={confirmEan !== null}
        title="Confirmar rellenado"
        message="¿Marcar este producto como rellenado? Se eliminará de la lista del Keller."
        confirmLabel="Sí, rellenado"
        cancelLabel="Cancelar"
        variant="danger"
        onConfirm={handleConfirmFilled}
        onCancel={handleCancelConfirm}
      />

      {toast && (
        <Toast message={toast} onClose={() => setToast(null)} />
      )}
    </div>
  )
}
