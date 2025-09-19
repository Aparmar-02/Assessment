## Stage 1: build
FROM node:18-alpine AS build
WORKDIR /app

# Install build deps
RUN apk add --no-cache --virtual .build-deps python3 make g++

COPY package.json package-lock.json* ./
RUN npm ci --production

COPY . .

RUN npm run build 2>/dev/null || true

## Stage 2: runtime (distroless-like)
FROM node:18-alpine AS runtime
WORKDIR /app

# Create non-root user
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

COPY --from=build /app/package.json ./package.json
COPY --from=build /app/node_modules ./node_modules
COPY --from=build /app/src ./src

USER appuser

ENV NODE_ENV=production
EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=3s --retries=3 CMD wget -qO- http://localhost:3000/health || exit 1

CMD ["node", "src/app.js"]
