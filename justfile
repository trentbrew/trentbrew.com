install:
    npm install --legacy-peer-deps

build:
    npm run build

run:
    npm run dev

cv-dev:
    npm install --prefix cv-site && npm run dev --prefix cv-site

gallery-sync:
    npm run gallery:sync
