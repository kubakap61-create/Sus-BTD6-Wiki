const express = require("express")
const router = express.Router()

const getPage = require("../controllers/btd.controller")

router.get("/", getPage.index)
router.get("/monkeys", getPage.monkeys)
router.get("/bloons", getPage.bloons)

module.exports = router