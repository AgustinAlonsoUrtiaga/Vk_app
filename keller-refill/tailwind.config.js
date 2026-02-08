/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      fontSize: {
        'touch': ['1.25rem', { lineHeight: '1.5' }],
        'touch-lg': ['1.5rem', { lineHeight: '1.4' }],
        'touch-xl': ['1.875rem', { lineHeight: '1.3' }],
        'touch-2xl': ['2.25rem', { lineHeight: '1.2' }],
      },
      minHeight: {
        'touch': '3rem',
        'touch-lg': '4rem',
      },
    },
  },
  plugins: [],
}
