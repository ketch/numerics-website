FROM httpd:latest

COPY ./www/html/ /usr/local/apache2/htdocs/
