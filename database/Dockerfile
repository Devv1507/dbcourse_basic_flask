FROM postgres:15

ENV POSTGRES_USER=library_user
ENV POSTGRES_PASSWORD=library123
ENV POSTGRES_DB=library_db

COPY ./*.sql /docker-entrypoint-initdb.d/

EXPOSE 5432