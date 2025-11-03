
# ============================
# Frontend multi-stage build (Node/Vite 或 Vue )
# ============================

# Build stage
FROM node:20 AS builder
WORKDIR /app
# COPY frontend/package*.json ./
# RUN npm ci
# COPY frontend/ ./
# RUN npm run build

# Runtime stage（静态资源由 Nginx 提供）
FROM nginx:1.27-alpine
# COPY --from=builder /app/dist /usr/share/nginx/html
# COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
