FROM node:24-slim

WORKDIR /usr/src/app
ENV NODE_ENV=production

# Install only production dependencies, exactly as pinned in package-lock.json
COPY package*.json ./
RUN npm ci --omit=dev && npm cache clean --force

# Bundle app source. Secrets are never copied in: .env is excluded by
# .dockerignore and supplied at runtime by docker compose (env_file).
COPY --chown=node:node . .

USER node
EXPOSE 3000
CMD [ "node", "server.js" ]
