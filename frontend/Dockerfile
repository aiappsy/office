# Build stage
FROM node:20-alpine as build

WORKDIR /app

COPY package*.json ./
# Legacy peer deps may be required based on earlier npm install output
RUN npm install --legacy-peer-deps

COPY . .

RUN npm run build

# Serve stage
FROM nginx:alpine

COPY --from=build /app/dist /usr/share/nginx/html
COPY nginx.conf.template /etc/nginx/templates/default.conf.template

ENV PORT=8080
ENV BACKEND_URL=http://backend:8888

EXPOSE 8080

CMD ["/bin/sh", "-c", "envsubst '${PORT} ${BACKEND_URL}' < /etc/nginx/templates/default.conf.template > /etc/nginx/conf.d/default.conf && exec nginx -g 'daemon off;'"]
