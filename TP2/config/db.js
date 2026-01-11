/*TODO Change the dialect to "postgres" and change environment variables when needed*/
module.exports = {
  username: process.env.POSTGRES_USER,
  password: process.env.POSTGRES_PASSWORD,
  database: process.env.POSTGRES_DATABASE,
  host: process.env.POSTGRES_HOST || 'localhost',
  port: process.env.POSTGRES_PORT || 5432,
  dialect: 'postgres'
}

/*TODO you may need to change another file (try to find it ^_^) hint:index */
