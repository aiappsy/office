FROM node:20-slim

# Install dependencies for html-pdf (PhantomJS)
RUN apt-get update && apt-get install -y \
    fontconfig \
    libfontconfig1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

# Cloud Run uses the PORT environment variable
EXPOSE 8080

CMD ["npm", "start"]
