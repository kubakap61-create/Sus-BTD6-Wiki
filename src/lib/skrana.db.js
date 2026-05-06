const fs =  require("fs")
const path = require("path")
const sqlite3 = require("sqlite3").verbose()

const dbPath = path.resolve(process.env.DATABASE_PATH || "./data/recipes.db")
const initSqlPath = path.resolve("./data/init.sql")

fs.mkdirSync(path.dirname(dbPath), { recursive: true })

const db = new sqlite3.Database(dbPath)

const initSql = fs.readFileSync(initSqlPath, "utf8")
db.exec(initSql, (error) => {
    if (error) {
        console.error("Villa vid ad frumstilla SQLite gagnagrunn:", error)
    } else {
        console.log("SQLite gagnagrunnur tilbuinn")
    }
});

module.exports = {
    all: (sql, params = []) => 
        new Promise((resolve, reject) => {
            db.all(sql, params, (error, rows) => {
                if (error) reject(error)
                else resolve(rows)
            })
        }),
    
    get: (sql, params = []) =>
        new Promise((resolve, reject) => {
            db.get(sql, params, (error, row) => {
                if (error) reject(error)
                else resolve(row)
            })
        }),
    
    run: (sql, params = []) =>
        new Promise((resolve, reject) => {
            db.run(sql, params, function (error) {
                if (error) reject(error)
                    else resolve({ id: this.lastID, changes: this.changes })
            })
        })
}