const mysql2 = require('mysql2');

const pool = mysql2.createPool({
    host: process.env.DB_HOST || 'localhost',
    port: process.env.DB_PORT || 3306,
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || 'Digvijay@2005',
    database: process.env.DB_NAME || 'mern_sunbeam',
    ssl: process.env.DB_HOST ? { rejectUnauthorized: false } : undefined
});
module.exports = pool;
