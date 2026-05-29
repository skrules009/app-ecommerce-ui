# ========== BUILD STAGE ==========
FROM node:20-alpine AS builder

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies (use --legacy-peer-deps for compatibility)
RUN npm install --legacy-peer-deps

# Copy source code
COPY . .

# Build the React app
# The BUILD environment can be set at build time for optimization
ARG REACT_APP_API_GATEWAY=https://20.228.90.59
ARG REACT_APP_APIM_GATEWAY=https://20.228.90.59
ARG REACT_APP_CLIENT_ID=a5b6ea93-a1d4-4043-855d-9dcf936a96f4
ARG REACT_APP_AUTHORITY=https://login.microsoftonline.com/33534a46-95bb-4d9b-bb5a-0e633778e553/v2.0
ARG REACT_APP_REDIRECT_URI=https://20.228.90.59
ARG REACT_APP_USE_APIM=true
ARG REACT_APP_USE_API_GATEWAY=true

# Set environment variables for build
ENV REACT_APP_API_GATEWAY=${REACT_APP_API_GATEWAY}
ENV REACT_APP_APIM_GATEWAY=${REACT_APP_APIM_GATEWAY}
ENV REACT_APP_CLIENT_ID=${REACT_APP_CLIENT_ID}
ENV REACT_APP_AUTHORITY=${REACT_APP_AUTHORITY}
ENV REACT_APP_REDIRECT_URI=${REACT_APP_REDIRECT_URI}
ENV REACT_APP_USE_APIM=${REACT_APP_USE_APIM}
ENV REACT_APP_USE_API_GATEWAY=${REACT_APP_USE_API_GATEWAY}
ENV CI=true

# Build the app
RUN npm run build

# ========== PRODUCTION STAGE ==========
FROM nginx:alpine

# Install curl for health checks
RUN apk add --no-cache curl

# Copy nginx configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy built app from builder stage
COPY --from=builder /app/build /usr/share/nginx/html

# Create a directory for environment-specific config
RUN mkdir -p /usr/share/nginx/html/env

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost/health || exit 1

# Expose port
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
