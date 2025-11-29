const mysql2 = require("mysql2");
require('dotenv').config();

let connectionParams;

const useLocalhost = process.env.USE_LOCALHOST === 'true';

if (useLocalhost) {
  console.log("Inside local");
  connectionParams = {
    host: "localhost",
    user: "root",
    password: "root",
    database: "e_commerce",
  };
} else {
  console.log("Using Railway DB");
  connectionParams = {
    host: process.env.DB_SERVER_HOST,
    user: process.env.DB_SERVER_USER,
    password: process.env.DB_SERVER_PASSWORD,
    database: process.env.DB_SERVER_DATABASE,
    port: process.env.DB_SERVER_PORT,
    ssl: {
      rejectUnauthorized: true
    }
  };
}

const pool = mysql2.createConnection(connectionParams);

pool.connect((err) => {
  if (err) console.log(err);
  else console.log("DB Connected to Railway");
});

module.exports = pool;
