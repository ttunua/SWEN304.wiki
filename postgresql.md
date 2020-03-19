pull latest postgres from docker

    docker pull postgres;


create a named docker container for postgres and run it in a terminal

    docker run --name postgres_304_a1 -e POSTGRES_PASSWORD=password postgres:latest;

from a second terminal run

    docker exec -it postgres_304_a1 psql -U postgres 

to log in to postgreSQL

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

INSERT INTO GOODS (gid, name, wid, in_stock, price)
    VALUES
       (557, 'Apple', '23XY', '50', '21');


INSERT INTO goods (gid, name, wid, in_stock, price) VALUES ('55555', null, ‘F15A’, 2, 99);

INSERT INTO goods (gid, name, wid, in_stock, price) VALUES (54556, ‘Lemon’, 'FV35’, 20, 43);

    (‘XYZ4’, ‘Wellington’, ‘Yummy’) into WHOLESALER


INSERT INTO goods
       [ ( column_name [, ...] ) ]
       VALUES ( value [, ...] )

INSERT INTO books (id, title, author_id, subject_id)
booktown-#        VALUES (41472, 'Practical PostgreSQL', 1212, 4);




INSERT INTO WHOLESALER(wid, name, location)
VALUES ('XYZ4', 'Wellington', 'Yummy');

question 3 a) tuples

(‘XYZ4’, ‘Wellington’, ‘Yummy’)  
(*null*, ‘Tasty’, ‘Wellington’)  
(‘FVT35’, ‘SweetFruits’, ‘Porirua’)  
(‘A15F’, ‘BetterFruits’, null)  
(‘23XY’, ‘GreatFruits’, ‘Wellington’)

INSERT INTO WHOLESALER(wid, name, location)
VALUES ('XYZ4', 'Wellington', 'Yummy');

INSERT INTO WHOLESALER(wid, name, location)
VALUES (null, 'Tasty', 'Wellington');

INSERT INTO WHOLESALER(wid, name, location)
VALUES ('FVT35', 'SweetFruits', 'Porirua');

del INTO WHOLESALER(wid, name, location)
VALUES ('A15F', 'BetterFruits', null);

del INTO WHOLESALER(wid, name, location)
VALUES ('23XY', 'GreatFruits', 'Wellington');


DELETE FROM wholesaler
WHERE wholesaler.wid = 'A15F';

DELETE FROM wholesaler
WHERE wholesaler.wid = '23XY';



