# Use a minimal Node.js runtime image
ARG NODE_VERSION=22.18.0
FROM node:${NODE_VERSION}-slim AS base

WORKDIR /app
ENV NODE_ENV=production

FROM base AS build
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y build-essential node-gyp pkg-config python-is-python3 && \
    rm -rf /var/lib/apt/lists/*

COPY server/package-lock.json server/package.json ./
RUN npm ci

COPY server .

FROM base
COPY --from=build /app /app

EXPOSE 3000
CMD ["npm", "run", "start"]
