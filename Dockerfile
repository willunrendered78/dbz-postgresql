FROM postgres:18.6

WORKDIR /app

COPY practice.sql dbz_data.csv seed.sql ./

EXPOSE 5432

CMD ["postgres"]