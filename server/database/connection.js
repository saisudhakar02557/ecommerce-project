const mysql2 = require("mysql2");
require('dotenv').config();

let connectionParams;

const useLocalhost = process.env.USE_LOCALHOST === 'true';

if (useLocalhost) {
  console.log("--- Connecting to Localhost MySQL ---");
  connectionParams = {
    host: "localhost",
    user: "root",
    password: "root",
    database: "e_commerce",
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0
  };
} else {
  console.log("--- Connecting to AWS RDS ---");
  connectionParams = {
    host: process.env.AWS_RDS_HOST,
    user: process.env.AWS_RDS_USER,
    password: process.env.AWS_RDS_PASSWORD,
    database: "e_commerce", // We define the DB here so the Pool auto-selects it
    port: process.env.AWS_RDS_PORT,
    ssl: {
      rejectUnauthorized: false
    },
    // --- POOL SETTINGS (The Fix) ---
    waitForConnections: true,
    connectionLimit: 10, // Allows up to 10 simultaneous connections
    queueLimit: 0
  };
}

// CHANGE: Use createPool instead of createConnection
const pool = mysql2.createPool(connectionParams);

// Optional: Test the connection when the server starts
// This isn't strictly necessary for the pool to work, but it gives you the console log you want.
pool.getConnection((err, connection) => {
  if (err) {
    console.error("Database Connection Failed:", err.message);
  } else {
    console.log("Database Connected Successfully!");
    connection.release(); // Important: Release it back to the pool immediately
  }
});

module.exports = pool;