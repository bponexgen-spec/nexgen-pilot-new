# Build client
FROM node:18-alpine AS client-build
WORKDIR /app/client
COPY client/package*.json ./
RUN npm install --production=false --silent
COPY client/ ./
RUN npm run build

# Install server deps
FROM node:18-alpine AS server-deps
WORKDIR /app/server
COPY server/package*.json ./
RUN npm install --production --silent

# Final image
FROM node:18-alpine
WORKDIR /app
COPY --from=server-deps /app/server/node_modules ./server/node_modules
COPY server/ ./server
COPY --from=client-build /app/client/dist ./server/public
EXPOSE 4000
ENV NODE_ENV=production
CMD ["node", "server/index.js"]
