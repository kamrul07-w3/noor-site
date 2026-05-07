FROM nginx:alpine

COPY index.html /usr/share/nginx/html/
COPY bg.mp4 /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]