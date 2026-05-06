const index = (req, res) => {
    res.render("index", {title: "BTD 6 Wiki"})
}

const monkeys = (req, res) => {
    res.render("monkeys", {title: "Monkeys"})
}

const bloons = (req, res) => {
    res.render("bloons", {title: "Bloons"})
}

module.exports = {
    index,
    monkeys,
    bloons
}