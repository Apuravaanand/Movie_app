# Use a lightweight and secure Node version
FROM node:18-alpine

# Set working directory inside the container
WORKDIR /app

# Copy dependency definition files first
COPY package*.json ./

# Install production dependencies cleanly
RUN npm ci --only=production

# Copy the rest of your source code (including the 'src' folder)
COPY . .

# Expose your backend port (adjust if your server.js uses a different port, e.g., 5000)
EXPOSE 5000

# Start the application using your start script
CMD ["npm", "start"]