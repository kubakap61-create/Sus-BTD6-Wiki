require("dotenv").config()

const express = require("express")
const path = require("path")

const router = require("./src/routes/btd.routes")
const recipeRoutes = require("./src/routes/recipeRoutes")

const app = express()
const PORT = process.env.PORT || 3000

app.set("view engine", "ejs")
app.set("views", path.join(__dirname, "src", "views"))
app.use(express.static(path.join(__dirname, "public")))

app.use("/", recipeRoutes)

app.use((req, res, next) => {
    return res.status(404).send("Deer is dancing rn")
})

app.use((err, req, res, next) => {
    console.error(err.stack)
    res.status(500).send("ohno")
})

app.listen(PORT, () => {
    console.log(`Server is running at http://localhost:${PORT}`)
})