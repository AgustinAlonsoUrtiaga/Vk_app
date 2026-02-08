export interface KellerItem {
  ean: string
  name: string | null
  qty_keller: number
  sold_count: number
  created_at?: string
}

export interface RefillNowRow {
  ean: string
  name: string | null
  qty_keller: number
  sold_count: number
  extra_sold?: number
  created_at?: string
}

export interface AddKellerForm {
  ean: string
  name: string
  qty_keller: number
}
