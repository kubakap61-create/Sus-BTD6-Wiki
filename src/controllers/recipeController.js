const recipeSerive = require("../services/recipeService")

const getParentOrChild = async (txt) => {
    const array = []
    let quantity = ""
    let bloon = ""
    let getId = false
    if (txt) {
        for (let i = 0; i < txt.length; i++) {
            const letter = txt[i];
            if (letter === "x") {
                getId = true
            } else if (letter === ",") {
                getId = false
                const b = await recipeSerive.getBloonById(Number(bloon))
                array.push([Number(quantity), b])
                quantity = ""
                bloon = ""
            } else {
                if (getId === false) {
                    quantity += letter
                } else if (getId === true) {
                    bloon += letter
                }
            }
        }
    }
    return array
}

const getHomePage = async (req, res) => {
    res.render("index", {
        title: "BTD6 Wiki",
    })
}

const monkeys = async (req, res) => {
    try {
        const monkeys = await recipeSerive.getAllMonkeys()

        res.render("monkeys", {
            title: "Monkeys",
            recipes: monkeys
        })
    } catch (error) {
        console.error("uhoh", error)
        res.status(500).send("Something went wrong")
    }
}

const monkey = async (req, res) => {
    try {
        const { id } = req.params
        const monkey = await recipeSerive.getMonkeyById(id)

        res.render("monkeyInfo", {
            title: monkey.name,
            monkey,
        })
    } catch (error) {
        console.error("uhoh", error)
        res.status(500).send("Something went wrong")
    }
}

const bloons = async (req, res) => {
    try {
        const bloons = await recipeSerive.getAllBloons()

        res.render("bloons", {
            title: "Bloons",
            recipes: bloons
        })
    } catch (error) {
        console.error("uhoh", error)
        res.status(500).send("Something went wrong")
    }
}

const bloon = async (req, res) => {
    try {
        const { id } = req.params
        const bloon = await recipeSerive.getBloonById(id)

        const child_of = await getParentOrChild(bloon.child_of)
        const parent_of = await getParentOrChild(bloon.parent_of)
        /*child_of.forEach(child => {
            console.log(child[1].name)
        });*/

        res.render("bloonInfo", {
            title: bloon.name,
            bloon,
            child_of,
            parent_of
        })
    } catch (error) {
        console.error("uhoh", error)
        res.status(500).send("Something went wrong")
    }
}

module.exports = {
    getHomePage,
    monkeys,
    monkey,
    bloons,
    bloon
}