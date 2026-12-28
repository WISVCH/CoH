# build static website
FROM node:26-alpine AS builder
RUN mkdir /app
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build
RUN npm prune --production

# Start the NGINX container.
FROM nginx
COPY --from=builder /app/_site /usr/share/nginx/html