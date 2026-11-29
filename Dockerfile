FROM postgres:18.6

WORKDIR /app

COPY practice.sql dsz_data.csv seed.sql ./

ENV POSTGRES_USER=cp_user
ENV POSTGRES_PASSWORD=password 
ENV POSTGRES_DB=cp_db

EXPOSE 5432

CMD [ "postgres"]