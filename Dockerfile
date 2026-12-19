
FROM node:22-bookworm-slim

WORKDIR /app

# Install production dependencies
COPY package*.json ./

RUN if [ -f package-lock.json ]; then \
      npm ci --omit=dev; \
    else \
      npm install --omit=dev; \
    fi

# Copy application source
COPY . .

RUN mkdir -p /app/uploads && chown -R node:node /app

# Run as non-root user
USER node

# Start backend
CMD ["npm", "start"]
