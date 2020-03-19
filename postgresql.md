pull latest postgres from docker

    docker pull postgres;


create a named docker container for postgres and run it in a terminal

    docker run --name postgres_304_a1 -e POSTGRES_PASSWORD=password postgres:latest;

from a second terminal run

    docker exec -it postgres_304_a1 psql -U postgres 

to log in to postgresql

Create the database and tables

    CREATE DATABASE swen304a1;

    CREATE TABLE WHOLESALER(
        wid VARCHAR (50) PRIMARY KEY,
       name VARCHAR (50) NOT NULL,
       location VARCHAR (355)
    );

    CREATE TABLE GOODS(
       gid VARCHAR (50) NOT NULL,
       name VARCHAR (50) NOT NULL,
       wid VARCHAR (50) NOT NULL,
       in_stock INTEGER NOT NULL,
       price INTEGER NOT NULL,
       CONSTRAINT gid_wid PRIMARY KEY (gid, wid),
       FOREIGN KEY (wid) REFERENCES WHOLESALER (wid)
    );

    
    INSERT INTO WHOLESALER(wid, name, location)
    VALUES
        ('23XY', 'GreatFruits', 'Wellington'),
        ('FVT35', 'Yummy', 'Wellington'),
        ('F15A', 'GreatFruits', 'Levin'),
        ('A15F', 'BetterFruits', 'Lower Hutt'),
        ('5AB32', 'NiceFruits', null);



    INSERT INTO GOODS (gid, name, wid, in_stock, price)
    VALUES
       (557, 'Apple', '23XY', '50', '21'),
       (85520, 'Pear', 'A15F', '0', '78'),
       (63311, 'Pear', 'FVT35', '211', '49'),
       (36773, 'Kiwi', '23XY', '50', '21'),
       (36773, 'Kiwi', 'FVT35', '29', '22');


from a host terminal run

    docker exec postgres_304_a1 pg_dump -U postgres -W -d swen304a1 > backups.sql

to dump a backup of the database 