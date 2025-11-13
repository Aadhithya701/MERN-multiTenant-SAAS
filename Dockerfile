FROM node:18-alpine

WORKDIR /usr/src/app

# Install dependencies
COPY package.json package-lock.json ./
RUN npm ci --legacy-peer-deps --prefer-offline --no-audit

# Copy source
COPY . .

# Build frontend assets (if present)
RUN if [ -f package.json ]; then npm run build:dev || true; fi

EXPOSE 3000

ENV NODE_ENV=production

CMD [ "node", "app.js" ]
