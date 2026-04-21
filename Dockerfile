FROM nginx:alpine

# Copiar el HTML al directorio que sirve Nginx
COPY rest-api-cheatsheet.html /usr/share/nginx/html/index.html

# (Opcional) config custom si quieres gzip, headers, etc.
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]