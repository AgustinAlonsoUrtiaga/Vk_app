-- Políticas RLS para que la app Flutter (anon key) pueda leer y escribir.
-- Ejecutá este script en Supabase: SQL Editor → New query → Pegar → Run.

-- PRUEBA RÁPIDA: si querés confirmar que el problema es RLS, deshabilitá temporalmente:
--   ALTER TABLE public.keller_items DISABLE ROW LEVEL SECURITY;
-- Recargá la app: si aparecen los productos, el problema es RLS. Volvé a habilitar y ejecutá el resto:
--   ALTER TABLE public.keller_items ENABLE ROW LEVEL SECURITY;

-- 0) Si tu tabla solo tiene (id, ean, name, qty_keller), agregá estas columnas:
-- ALTER TABLE public.keller_items ADD COLUMN IF NOT EXISTS sold_count int4 NOT NULL DEFAULT 0;
-- ALTER TABLE public.keller_items ADD COLUMN IF NOT EXISTS created_at timestamptz DEFAULT now();

-- 1) Tabla keller_items: permitir SELECT, INSERT, UPDATE, DELETE para anon
ALTER TABLE public.keller_items ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Allow anon read keller_items" ON public.keller_items;
CREATE POLICY "Allow anon read keller_items"
  ON public.keller_items FOR SELECT
  TO anon
  USING (true);

DROP POLICY IF EXISTS "Allow anon insert keller_items" ON public.keller_items;
CREATE POLICY "Allow anon insert keller_items"
  ON public.keller_items FOR INSERT
  TO anon
  WITH CHECK (true);

DROP POLICY IF EXISTS "Allow anon update keller_items" ON public.keller_items;
CREATE POLICY "Allow anon update keller_items"
  ON public.keller_items FOR UPDATE
  TO anon
  USING (true)
  WITH CHECK (true);

DROP POLICY IF EXISTS "Allow anon delete keller_items" ON public.keller_items;
CREATE POLICY "Allow anon delete keller_items"
  ON public.keller_items FOR DELETE
  TO anon
  USING (true);

-- 2) Vista refill_now: si tiene RLS, permitir SELECT (o deshabilitar RLS en la vista)
-- Si refill_now es una vista, normalmente hereda permisos; si da error al leer, ejecutá:
-- ALTER VIEW public.refill_now SET (security_invoker = false);
