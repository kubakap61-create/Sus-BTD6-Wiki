const db = require("../lib/skrana.db")

const getAllMonkeys = async () => {
    const rows = await db.all('SELECT * FROM monkeys ORDER BY id ASC')
    return rows
}

const getMonkeyById = async (id) => {
    const rows = await db.all('SELECT * FROM monkeys ORDER BY id ASC')
    let findMonkey = 1
    if (rows && rows.length > 0) {
        rows.forEach(recipe => {
            if (recipe.id == id) {
                findMonkey = recipe
            }
        })
    }
    return findMonkey
}

const getAllBloons = async () => {
    const rows = await db.all('SELECT * FROM bloons ORDER BY id ASC')
    return rows
}

const getBloonById = async (id) => {
    const rows = await db.all('SELECT * FROM bloons ORDER BY id ASC')
    let findBloon = 1
    if (rows && rows.length > 0) {
        rows.forEach(recipe => {
            if (recipe.id == id) {
                findBloon = recipe
            }
        })
    }
    return findBloon
}

module.exports = {
    getAllMonkeys,
    getMonkeyById,
    getAllBloons,
    getBloonById
}