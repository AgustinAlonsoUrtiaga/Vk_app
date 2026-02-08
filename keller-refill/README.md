# Keller Refill

Web app para iPad (touch-friendly) para gestionar el rellenado del Keller y agregar productos. Conecta con Supabase y está pensada para deploy en Vercel.

## Stack

- React 18 + Vite + TypeScript
- TailwindCSS
- Supabase JS v2
- React Router
- Estado con hooks (sin Redux)

## Setup local

1. Clonar o entrar en la carpeta del proyecto:
   ```bash
   cd keller-refill
   ```

2. Instalar dependencias:
   ```bash
   npm install
   ```

3. Crear archivo de entorno (copiar desde `.env.example`):
   ```bash
   cp .env.example .env
   ```
   Editar `.env` y reemplazar los placeholders con tus credenciales de Supabase:
   - `VITE_SUPABASE_URL`: URL del proyecto (ej. `https://xxxx.supabase.co`)
   - `VITE_SUPABASE_ANON_KEY`: anon/public key del proyecto

4. Arrancar en desarrollo:
   ```bash
   npm run dev
   ```
   Abrir la URL que muestre Vite (ej. `http://localhost:5173`).

## Variables de entorno

| Variable | Descripción |
|----------|-------------|
| `VITE_SUPABASE_URL` | URL del proyecto Supabase |
| `VITE_SUPABASE_ANON_KEY` | Clave anónima (pública) de Supabase |

Sin estas variables la app no arranca (el cliente de Supabase las exige).

## Build

```bash
npm run build
```

La salida queda en `dist/`. Para probar en local:

```bash
npm run preview
```

## Deploy en Vercel

1. Subir el proyecto a un repo (GitHub, GitLab, Bitbucket).

2. En [Vercel](https://vercel.com), **Add New Project** y conectar el repo.

3. **Root Directory**: si la app está en una subcarpeta (ej. `keller-refill`), configurar ese directorio como raíz del proyecto.

4. **Build and Output** (Vite suele detectarse solo):
   - Build Command: `npm run build`
   - Output Directory: `dist`
   - Install Command: `npm install`

5. **Environment Variables**: en Settings → Environment Variables agregar:
   - `VITE_SUPABASE_URL` = tu Supabase URL
   - `VITE_SUPABASE_ANON_KEY` = tu Supabase anon key  
   Aplicar a Production (y Preview si quieres).

6. Deploy. Vercel usará el build de Vite; no hace falta `vercel.json` salvo que quieras redirecciones/headers extra (ej. SPA fallback ya lo maneja Vite).

### Resumen de comandos

```bash
npm install
npm run dev    # desarrollo
npm run build  # build para producción
# En Vercel: configurar env vars y deploy
```

## Supabase: RLS (Row Level Security)

La app usa:

- **Vista de solo lectura**: `public.refill_now` (SELECT).
- **Tabla**: `public.keller_items` (SELECT, INSERT, UPDATE, UPSERT, DELETE).

Si en tu proyecto **no** tenés RLS o las políticas no permiten esto, podés usar las siguientes políticas mínimas (ambiente interno; sin login todo el mundo con la anon key puede leer/escribir).

Ejecutar en el SQL Editor de Supabase:

```sql
-- Habilitar RLS en la tabla
ALTER TABLE public.keller_items ENABLE ROW LEVEL SECURITY;

-- Permitir SELECT en keller_items (para la app y para la view)
CREATE POLICY "Allow read keller_items"
  ON public.keller_items FOR SELECT
  USING (true);

-- Permitir INSERT en keller_items
CREATE POLICY "Allow insert keller_items"
  ON public.keller_items FOR INSERT
  WITH CHECK (true);

-- Permitir UPDATE en keller_items (para UPSERT / Reemplazar)
CREATE POLICY "Allow update keller_items"
  ON public.keller_items FOR UPDATE
  USING (true)
  WITH CHECK (true);

-- Permitir DELETE en keller_items (para "Rellenado")
CREATE POLICY "Allow delete keller_items"
  ON public.keller_items FOR DELETE
  USING (true);

-- La vista refill_now suele leer de keller_items; si refill_now está en public
-- y solo hace SELECT a keller_items, con las políticas de SELECT ya alcanza.
-- Si creaste la vista con SECURITY INVOKER o en otro esquema, puede que necesites
-- una policy explícita para la vista; en muchos casos no hace falta.
```

Estructura esperada:

- **Tabla** `public.keller_items`:  
  `ean` (text, PK), `name` (text, nullable), `qty_keller` (int4), `sold_count` (int4, default 0), `created_at` (timestamptz, default now()).

- **Vista** `public.refill_now`:  
  columnas: `ean`, `name`, `qty_keller`, `sold_count`, `extra_sold`, `created_at`; filtro: `sold_count >= qty_keller`.

Si tu vista tiene otro nombre de columnas o filtro, adaptá la app o la vista para que coincidan.

## UX / iPad

- Fuentes y botones grandes, espaciado generoso, alto contraste.
- Navegación: sidebar tipo rail en viewport ≥ 900px; tabs abajo en pantallas chicas.
- Pensado para uso táctil y como “app instalada” desde Safari (PWA opcional en el futuro).

## Seguridad

- Por ahora **no hay login**. Toda persona que tenga la URL y la anon key puede usar la app.
- La anon key va en el front (env en build); la seguridad de datos depende de RLS en Supabase.
- Para uso interno; cuando quieras restringir acceso, agregá auth (Supabase Auth) y políticas RLS por usuario/rol.
