# --- Stage 1: Build the React Application ---
FROM node:18-alpine AS builder
WORKDIR /app

# Copy dependency files
COPY package*.json ./

# Install all dependencies (dev dependencies are needed for Vite to build)
RUN npm ci

# Copy the rest of your frontend code
COPY . .

# Build the project (Vite outputs to /app/dist)
RUN npm run build

# --- Stage 2: Serve with Nginx Web Server ---
FROM nginx:alpine

# Copy the built files from Stage 1 into Nginx's web directory
COPY --from=builder /app/dist /usr/share/nginx/html

# Expose port 80 for web traffic
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]