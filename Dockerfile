# ---- Stage 1: Builder ----
FROM node:24-slim AS builder

WORKDIR /app

# Copy package.json and package-lock.json first for caching
COPY package*.json ./

# Install dependencies (production only)
RUN npm ci --omit=dev

# Copy the rest of the app
COPY . .

# ---- Stage 2: Production ----
FROM node:24-slim

WORKDIR /app

ENV NODE_ENV=production

# Copy node_modules and app from builder
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app ./

# Install PM2 globally
RUN npm install pm2 -g

# Expose the port your app listens on
EXPOSE 3000

# Run the app with PM2 in cluster mode, 3 workers (adjust as needed)
CMD ["pm2-runtime", "index.js", "-i", "1", "--name", "app"]