# ==========================================
# Phase 1: Build the Vite React Frontend
# ==========================================
FROM node:24-alpine AS client-builder
WORKDIR /app/client

# Install client dependencies
COPY client/package*.json ./
RUN npm ci

# Copy client source and build
COPY client/ ./
RUN npm run build

# ==========================================
# Phase 2: Set up the Express Backend
# ==========================================
FROM node:24-alpine AS server-runner
WORKDIR /app/server
ENV NODE_ENV=production
ENV PORT=3001

# Install server dependencies
COPY server/package*.json ./
RUN npm ci --omit=dev

# Copy server code
COPY server/ ./

# Copy built frontend assets from Phase 1 into the server's public folder
COPY --from=client-builder /app/client/dist ./public

# Expose backend port
EXPOSE 3001

# Define persistent volume for the SQLite database
VOLUME ["/app/server/data"]

# Run the backend server
CMD ["node", "server.js"]
