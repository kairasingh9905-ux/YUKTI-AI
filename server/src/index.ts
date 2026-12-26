import "dotenv/config"
import cors from "cors"
import express from "express"
import admin from "./routes/admin.js"
import checkin from "./routes/checkin.js"
import payments from "./routes/payments.js"
import rooms from "./routes/rooms.js"

const app = express()
app.use(cors({ origin: process.env.CLIENT_URL }))
app.use(express.json())

app.use("/api/admin", admin)
app.use("/api/checkin", checkin)
app.use("/api/payments", payments)
app.use("/api/rooms", rooms)

app.listen(5000, () => console.log("Server running on port 5000"))
