
FROM nginx:alpine

# Copy project files into Nginx web directory
COPY . /usr/share/nginx/html/

# Configure Nginx to listen on port 3000
RUN sed -i 's/listen       80;/listen       3000;/' /etc/nginx/conf.d/default.conf

# Expose port 3000
EXPOSE 3000

# Start Nginx in foreground
CMD ["nginx", "-g", "daemon off;"]
