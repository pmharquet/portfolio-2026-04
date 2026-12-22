# Portfolio 2026-04

Portfolio : Full Stack Developer & ML Engineer.  
Stack : React 18 · TypeScript · Tailwind CSS · Vite · React Router v6.

## Installation

```bash
git clone git@github.com:Oriloo/portfolio-2026-04.git
cd portfolio-2026-04
npm install
npm run dev      # http://localhost:5173
npm run build    # build production → dist/
```

## Production

```bash
docker compose up -d --build
```

L'image compile le site, puis nginx (sans root) sert `dist/` sur le port 5173.
Pour reprendre les correctifs des images de base : `docker compose build --pull --no-cache`.
