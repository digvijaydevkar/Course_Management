const pool = require('./db/pool');

pool.query("ALTER TABLE users MODIFY COLUMN password VARCHAR(255)", (err) => {
    if (err) {
        console.error(err);
    } else {
        console.log("Column password altered to VARCHAR(255)");
    }
    process.exit();
});
