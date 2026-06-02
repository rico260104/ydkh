/** @type {import('tailwindcss').Config} */
export default {
  content: ['./src/**/*.{html,js,svelte,ts}'],
  theme: {
    extend: {
      colors: {
        primary: {
          DEFAULT: '#1f7a33',
          dark: '#14532d',
          light: '#3bb54a'
        },
        accent: {
          DEFAULT: '#f2d31b',
          dark: '#c9a900'
        }
      },
      fontFamily: {
        sans: ['Inter', 'system-ui', 'sans-serif']
      }
    }
  },
  plugins: []
};
