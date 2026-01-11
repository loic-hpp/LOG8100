# Random Web APP Node JS app

To launch the application follow the steps below

# Variable Environment

Complete the file `vars.env` and put theses variables

```
POSTGRES_USER=...
POSTGRES_DATABASE=...
POSTGRES_PASSWORD=...
POSTGRES_HOST=database
POSTGRES_RANDOM_ROOT_PASSWORD=yes
```

### Database Config

use https://sequelize.org/

### Docker Image

Port 9090 is use for the app
Port 5432 is used for the postgres database
In the docker-compose file the environnement variable are passed via file vars.env 

### Manual Setup

Install Dependencies

```bash
# Install npm version 8.17.0
nvm install 8
npm install 
```

Start the application

* With docker

  ```bash
  docker compose up -d
  ```
* Locally

  ```bash
  nvm use 8
  export POSTGRES_USER=dvna \
  export POSTGRES_DATABASE=dvna \
  export POSTGRES_PASSWORD=L0g8100 \
  export POSTGRES_RANDOM_ROOT_PASSWORD=yes
  npm start
  ```

Access the application at [http://localhost:9090](http://localhost:9090)
