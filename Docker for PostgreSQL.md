docker pull postgres;

docker run --name postgres_304_a1 -e POSTGRES_PASSWORD=password postgres:latest;

docker exec -it postgres_304_a1 bash

/usr/bin/psql -U postgres postgres;

CREATE DATABASE swen304a1;

CREATE TABLE GOODS(
   gid VARCHAR (50) NOT NULL,
   name VARCHAR (50) NOT NULL,
   wid VARCHAR (50) NOT NULL,
   in_stock INTEGER NOT NULL,
   price INTEGER NOT NULL,
   CONSTRAINT gid_wid PRIMARY KEY (gid, wid),
   FOREIGN KEY (wid) REFERENCES WHOLESALER (wid)
);


pg_dump -U postgres -W -d swen304a1 > backups.sql




CREATE TABLE WHOLESALER(
    wid VARCHAR (50) PRIMARY KEY,
   name VARCHAR (50) NOT NULL,
   location VARCHAR (355) NOT NULL
);


INSERT INTO GOODS (gid, name, wid, in_stock, price)
VALUES
   (557, 'Apple', '23XY', '50', '21'),
   (85520, 'Pear', 'A15F', '0', '78'),
   (63311, 'Pear', 'FVT35', '211', '49'),
   (36773, 'Kiwi', '23XY', '50', '21'),
   (36773, 'Kiwi', 'FVT35', '29', '22');

INSERT INTO WHOLESALER(wid, name, location)
VALUES
    ('23XY', 'GreatFruits', 'Wellington'),
    ('FVT35', 'Yummy', 'Wellington'),
    ('F15A', 'GreatFruits', 'Levin'),
    ('A15F', 'BetterFruits', 'Lower Hutt'),
    ('5AB32', 'NiceFruits', 'null');


Create a dump of the postgre sql database. This can be used to reconstruct everything later

docker exec postgres_304_a1 pg_dump -U postgres swen304a1 > backup.sql

docker exec postgres_304_a1 pg_dump -U postgres -W -t wholesaler -t goods -d swen304a1 > all_tables.sql

docker exec postgres_304_a1 pg_dump -U postgres -W -d swen304a1 > backups.sql

pg_dump -U postgres -W -t wholesaler -t goods -d swen304a1 > all_tables.sql


delete the docker container

rebuild docker container

recreate the database table

    docker exec -it postgres psql -U postgres
docker exec -i postgres_304_a1 psql -U postgres -d swen304a1 < backups.sql

docker exec -i postgres_304_a1 psql -U postgres -d swen304a1 < all_tables.sql


