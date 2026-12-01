FROM node:24.23.0-slim@sha256:f3690d9da7fcdea20facb2f14f08cbd0f6e442164d8b4bae44f11e850597b48f
WORKDIR /app
COPY package.json package-lock.json ./
# npm is only needed for the install; drop it so its bundled deps (undici, brace-expansion) never ship
RUN --mount=type=cache,target=/root/.npm npm ci --omit=dev --no-audit --no-fund \
 && rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx
COPY . .
ENV PORT=3000 DATA_DIR=/data NODE_NO_WARNINGS=1
EXPOSE 3000
# history lives in /data (a volume); a new empty volume takes this owner from the image
RUN mkdir -p /data && chown node:node /data
USER node
CMD ["node", "server.mjs"]
