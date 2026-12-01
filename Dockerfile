# GARUDA-ISRO // static site container (Google Cloud Run, Azure, Render, Fly, any Docker host)
FROM nginx:1.27-alpine

# nginx:alpine renders *.template files with environment variables at start-up,
# so the server listens on whatever $PORT the cloud platform injects (Cloud Run uses 8080).
ENV PORT=8080
COPY nginx.conf /etc/nginx/templates/default.conf.template
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 8080
