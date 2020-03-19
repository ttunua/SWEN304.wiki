
- remove the docker container if it already exits

        docker rm -f postgres_304_a1

- run a new docker container

        docker run --name postgres_304_a1 -e POSTGRES_PASSWORD=password postgres:latest;

- create the database again

        docker exec -it postgres_304_a1 psql -U postgres

        CREATE DATABASE swen304a1;

- import the backup to the database from a previous database dump

        docker exec -i postgres_304_a1 psql -U postgres -d swen304a1 < backups.sql