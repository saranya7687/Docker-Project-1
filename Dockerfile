FROM python:3.7
RUN apt-get update && apt-get install -y \
    default-libmysqlclient-dev \
    build-essential
RUN pip install flask mysqlclient requests flask_mysqldb
VOLUME /flask
COPY flask/ /flask
EXPOSE 8080
WORKDIR /flask
CMD [ "python", "./app_script.py" ]
