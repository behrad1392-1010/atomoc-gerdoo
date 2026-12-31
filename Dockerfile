FROM node:24-alpine

ENV NODE_ENV=production \
    PORT=4000

WORKDIR /app

# ابستنیها را ابتدا کپی میکنیم تا لایه npm ci کش شود
COPY backend/package.json backend/package-lock.json ./backend/
RUN cd backend && npm ci --omit=dev --no-audit --no-fund

# سپس بقیه کدها
COPY backend ./backend
COPY index.html ./index.html
COPY contests.html ./contests.html
COPY ranking.html ./ranking.html
COPY about.html ./about.html
COPY contact.html ./contact.html
COPY admin.html ./admin.html
COPY tutorials.html ./tutorials.html
COPY assets ./assets
COPY robots.txt ./robots.txt
COPY sitemap.xml ./sitemap.xml

EXPOSE 4000

CMD ["node", "backend/server.js"]
