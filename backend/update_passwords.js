const pool = require('./db/pool');
const cryptojs = require('crypto-js');

pool.query("SELECT * FROM users", (err, users) => {
    if (err) {
        console.error(err);
        process.exit(1);
    }

    if (users.length === 0) {
        console.log("No users found.");
        process.exit(0);
    }

    let completed = 0;
    users.forEach(user => {
        // Only hash if it looks like plain text (e.g. length is less than 50)
        if (user.password && user.password.length < 50) {
            const hashed = cryptojs.SHA224(user.password).toString();
            pool.query("UPDATE users SET password = ? WHERE email = ?", [hashed, user.email], (err) => {
                if (err) console.error("Failed to update user", user.email, err);
                else console.log("Updated password for", user.email);
                
                completed++;
                if (completed === users.length) process.exit(0);
            });
        } else {
            console.log("Skipping user", user.email, "as password already looks hashed.");
            completed++;
            if (completed === users.length) process.exit(0);
        }
    });
});
