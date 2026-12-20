# trentbrew.com/cv

Vue 3 + Vite rebuild of the Framer CV. Content lives in `src/data/cv.js`.

## Dev

From repo root:

```bash
just cv-dev
# or
npm run dev --prefix cv-site
```

Opens at http://localhost:5173/cv/ (Vite dev base).

## Build

`npm run build` at repo root runs `build:cv` first and copies output to `public/cv/`, then the main Vue 2 app build includes it under `dist/cv/`.