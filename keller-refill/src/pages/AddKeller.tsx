import { useState } from 'react'
import { supabase } from '@/lib/supabaseClient'
import { Toast } from '@/components/Toast'

const EAN_REGEX = /^\d{8,14}$/

export function AddKeller() {
  const [ean, setEan] = useState('')
  const [name, setName] = useState('')
  const [qtyKeller, setQtyKeller] = useState<number>(1)
  const [toast, setToast] = useState<string | null>(null)
  const [conflictEan, setConflictEan] = useState<string | null>(null)
  const [isSubmitting, setIsSubmitting] = useState(false)

  const validEan = EAN_REGEX.test(ean.replace(/\s/g, ''))
  const validQty = Number.isInteger(qtyKeller) && qtyKeller >= 1
  const canSubmit = validEan && name.trim().length > 0 && validQty && !isSubmitting

  const resetForm = () => {
    setEan('')
    setName('')
    setQtyKeller(1)
    setConflictEan(null)
  }

  const handleSubmit = async (replace = false) => {
    const cleanEan = ean.replace(/\s/g, '')
    if (!EAN_REGEX.test(cleanEan) || !name.trim() || qtyKeller < 1) return
    setIsSubmitting(true)
    setConflictEan(null)

    if (replace) {
      const { error } = await supabase
        .from('keller_items')
        .upsert(
          { ean: cleanEan, name: name.trim(), qty_keller: qtyKeller, sold_count: 0 },
          { onConflict: 'ean' }
        )
      setIsSubmitting(false)
      if (error) {
        setToast(`Error: ${error.message}`)
        return
      }
      setToast('Producto reemplazado correctamente')
      resetForm()
      return
    }

    const { error } = await supabase.from('keller_items').insert({
      ean: cleanEan,
      name: name.trim(),
      qty_keller: qtyKeller,
      sold_count: 0,
    })

    setIsSubmitting(false)
    if (error) {
      if (error.code === '23505') {
        setConflictEan(cleanEan)
        setToast('Ya existe un producto con ese EAN')
        return
      }
      setToast(`Error: ${error.message}`)
      return
    }
    setToast('Producto agregado al Keller')
    resetForm()
  }

  return (
    <div className="p-4 md:p-6 max-w-2xl">
      <h1 className="text-touch-2xl font-bold text-white mb-8">Agregar al Keller</h1>

      <form
        className="space-y-6"
        onSubmit={(e) => {
          e.preventDefault()
          handleSubmit(false)
        }}
      >
        <div>
          <label htmlFor="add-ean" className="block text-touch font-medium text-slate-300 mb-2">
            EAN (8–14 dígitos)
          </label>
          <input
            id="add-ean"
            type="text"
            inputMode="numeric"
            pattern="[0-9\s]{8,14}"
            value={ean}
            onChange={(e) => setEan(e.target.value.replace(/\D/g, '').slice(0, 14))}
            className="w-full min-h-touch-lg rounded-xl border border-slate-500 bg-slate-800 px-4 text-touch-lg text-white placeholder-slate-500 focus:outline-none focus:ring-2 focus:ring-sky-500"
            placeholder="Ej: 4001686313521"
          />
          {ean.length > 0 && !validEan && (
            <p className="mt-1 text-touch text-amber-400">EAN debe tener entre 8 y 14 dígitos</p>
          )}
        </div>

        <div>
          <label htmlFor="add-name" className="block text-touch font-medium text-slate-300 mb-2">
            Nombre
          </label>
          <input
            id="add-name"
            type="text"
            value={name}
            onChange={(e) => setName(e.target.value)}
            className="w-full min-h-touch-lg rounded-xl border border-slate-500 bg-slate-800 px-4 text-touch-lg text-white placeholder-slate-500 focus:outline-none focus:ring-2 focus:ring-sky-500"
            placeholder="Nombre del producto"
          />
        </div>

        <div>
          <label htmlFor="add-qty" className="block text-touch font-medium text-slate-300 mb-2">
            Cantidad en Keller (≥ 1)
          </label>
          <input
            id="add-qty"
            type="number"
            min={1}
            value={qtyKeller}
            onChange={(e) => setQtyKeller(Math.max(1, parseInt(e.target.value, 10) || 1))}
            className="w-full min-h-touch-lg rounded-xl border border-slate-500 bg-slate-800 px-4 text-touch-lg text-white focus:outline-none focus:ring-2 focus:ring-sky-500"
          />
        </div>

        <div className="flex flex-col sm:flex-row gap-4">
          <button
            type="submit"
            disabled={!canSubmit}
            className="flex-1 min-h-touch-lg rounded-xl bg-sky-500 hover:bg-sky-400 disabled:opacity-50 text-white font-semibold text-touch-lg transition"
          >
            Agregar
          </button>
          {conflictEan && (
            <button
              type="button"
              onClick={() => handleSubmit(true)}
              disabled={!canSubmit}
              className="flex-1 min-h-touch-lg rounded-xl border border-amber-500 bg-amber-500/20 text-amber-400 hover:bg-amber-500/30 font-semibold text-touch transition"
            >
              Reemplazar
            </button>
          )}
        </div>
      </form>

      {toast && <Toast message={toast} onClose={() => setToast(null)} />}
    </div>
  )
}
