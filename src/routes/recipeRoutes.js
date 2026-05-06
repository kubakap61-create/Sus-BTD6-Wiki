const express = require("express")
const router = express.Router()
const recipeController = require("../controllers/recipeController")

router.get("/", recipeController.getHomePage)
router.get("/monkeys", recipeController.monkeys)
router.get("/bloons", recipeController.bloons)
router.get("/monkey/:id", recipeController.monkey)
router.get("/bloon/:id", recipeController.bloon)

module.exports = router