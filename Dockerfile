FROM nginx:alpine
COPY index.html places.json /usr/share/nginx/html/
EXPOSE 80
