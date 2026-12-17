FROM ubuntu:latest

RUN apt update && \
    apt install -y apache2 && \
    rm -rf /var/www/html/*

COPY . /var/www/html/

EXPOSE 80

CMD ["apachectl", "-D", "FOREGROUND"]

