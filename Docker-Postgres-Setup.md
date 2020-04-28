Using Docker for Postgres 

- Install [Docker](https://www.docker.com/get-started). Docker can be thought of as very lightweight virtual machines

- Pull Postgres from docker 
	
        docker pull postgres

- Make Directory for the docker container to save/load data. This is so that we can kill/remove docker containers later and allow docker to handle saving/loading data from this defined directory
	
        mkdir -p $HOME/docker/volumes/postgres

- Run the Postgres container with the directory we just created for saving/loading 

        docker run --rm \
                   --name swen304docker \
                   -e POSTGRES_PASSWORD=docker \
                   -d \
                   -p 5432:5432 \
                   -v $HOME/docker/volumes/postgres:/var/lib/postgresql/data \
                   postgres

— rm: Automatically remove the container and it’s associated file system upon exit. In general, if we are running lots of short term containers, it is good practice to to pass rm flag to the docker run command for automatic cleanup and avoid disk space issues. We can always use the v option (described below) to persist data beyond the lifecycle of a container

— name: An identifying name for the container. We can choose any name we want. Note that two existing (even if they are stopped) containers cannot have the same name. In order to re-use a name, you would either need pass the rm flag to the docker run command or explicitly remove the container by using the command docker rm [container name].

-e: Expose environment variable of name POSTGRES_PASSWORD with value docker to the container. This environment variable sets the superuser password for PostgreSQL. We can set POSTGRES_PASSWORD to anything we like. I just choose it to be docker for demonstration. There are additional environment variables you can set. These include POSTGRES_USER and POSTGRES_DB. POSTGRES_USER sets the superuser name. If not provided, the superuser name defaults to postgres. POSTGRES_DB sets the name of the default database to setup. If not provided, it defaults to the value of POSTGRES_USER.

-d: Launches the container in detached mode or in other words, in the background.

-p: Bind port 5432 on localhost to port 5432 within the container. This option enables applications running out side of the container to be able to connect to the Postgres server running inside the container.

-v: Mount $HOME/docker/volumes/postgres on the host machine to the container side volume path /var/lib/postgresql/data created inside the container. This ensures that postgres data persists even after the container is removed.

- Connect to the Postgres server, using docker, as the user postgres. Then do some things like create a database and some tables with info
	
        docker exec -it swen304docker psql -U postgres

- Kill the container when you are finished, for example 

        docker kill swen304docker 

- When you run the docker container again the data created before will be loaded, for example

                docker run --rm \
                           --name swen304docker \
                           -e POSTGRES_PASSWORD=docker \
                           -d \
                           -p 5432:5432 \
                           -v $HOME/docker/volumes/postgres:/var/lib/postgresql/data \
                           postgres

The run command will check the directory we created earlier and load in data saved when the previous container was killed

- to remove the container data and start again delete the directory:

        rm -f -r $HOME/docker/volumes/postgres


DataGrip

We can setup DataGrip to connect to the docker container exposing itself over port 5432 on localhost 


- Setup and add the drivers for postgres when prompted. Then add a Data Source
 ![](public/dockerpostgres1.png)
 
- You can connect to the swen304a1 database (or any created) by filling in the fields here. Recall the user is 'postgres' and the password is 'docker'
 ![](public/dockerpostgres2.png)
 
- When we have successfully connected we can look at info
 ![](public/dockerpostgres3.png)