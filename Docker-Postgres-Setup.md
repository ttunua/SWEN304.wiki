Using Docker for Postgres 



Article: https://hackernoon.com/dont-install-postgres-docker-pull-postgres-bee20e200198

Followed the guide. Its probably the best way to setup containers for Postgres students 

Didn’t install Postgres on Mac so used docker to connect to the Postgres server 

- Pull Postgres from docker 
	
        docker pull postgres

- Make Directory for the docker container to save/load data. This is so that we can kill/remove docker containers later and allow docker to handle saving/loading data from this defined directory
	
        mkdir -p $HOME/docker/volumes/postgres

- Run the Postgres container with the directory we just created for saving/loading 

        docker run --rm   --name pg-docker -e POSTGRES_PASSWORD=docker -d -p 5432:5432 -v $HOME/docker/volumes/postgres:/var/lib/postgresql/data  postgres

- Connect to the Postgres server, using docker, as the user postgres. Then do some things like create a database and some tables with info
	
        docker exec -it pg-docker psql -U postgres

- Kill the container when you are finished for example 

        docker kill pg-docker 

- When you run the docker container again the data created before will be loaded for example

        docker run --rm   --name pg-docker -e POSTGRES_PASSWORD=docker -d -p 5432:5432 -v $HOME/docker/volumes/postgres:/var/lib/postgresql/data  postgres

The run command will check the directory we created earlier and load in data saved when the previous container was killed
