import type { RefillNowRow } from '@/lib/types'

export interface RefillCardProps {
  item: RefillNowRow
  onMarkFilled: () => void
  isMarking?: boolean
}

export function RefillCard({ item, onMarkFilled, isMarking = false }: RefillCardProps) {
  const name = item.name ?? 'Sin nombre'
  const soldQty = `${item.sold_count} / ${item.qty_keller}`

  return (
    <article className="rounded-2xl border border-slate-600 bg-slate-800 p-6 shadow-lg space-y-4">
      <h3 className="text-touch-2xl font-bold text-white leading-tight">
        {name}
      </h3>
      <p className="text-touch text-slate-400 font-mono">{item.ean}</p>
      <p className="text-touch-lg text-slate-300">
        Vendidos: <strong className="text-white">{soldQty}</strong>
      </p>
      <div className="flex flex-wrap items-center gap-3">
        <span className="inline-flex items-center px-4 py-2 rounded-xl bg-amber-500/20 text-amber-400 text-touch font-semibold border border-amber-500/40">
          LISTO PARA RELLENAR
        </span>
      </div>
      <button
        type="button"
        onClick={onMarkFilled}
        disabled={isMarking}
        className="w-full min-h-touch-lg rounded-xl bg-emerald-600 hover:bg-emerald-500 disabled:opacity-50 text-white font-semibold text-touch-lg transition"
      >
        {isMarking ? '…' : '✅ Rellenado'}
      </button>
    </article>
  )
}
