# Stage 1: Prepare website files
FROM alpine:3.21 AS builder

WORKDIR /app

COPY index.html .

RUN mkdir -p /output && cp index.html /output/index.html

# Stage 2: Run website using Nginx

FROM nginx:stable

COPY --from=builder /output/index.html /usr/share/nginx/html/index.html

EXPOSE 80
