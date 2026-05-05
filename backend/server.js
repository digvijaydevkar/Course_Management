require('dotenv').config();
const express = require("express")
const app = express()
const cors = require('cors')

const courseRouter = require('./routes/courses')
const videosRouter = require('./routes/videos')
const studentDataRouter  = require('./routes/studentData')
const commonRouter = require('./routes/common')
const {authUser, checkAuthorization} = require('./utils/auth')
const studentRouter = require('./routes/student')

app.use(cors({
  origin: process.env.FRONTEND_URL || 'http://localhost:5173', // vite frontend
  credentials: true
}))



app.use(express.json())
app.use("/",commonRouter)
app.use(authUser)
app.use('/courses', courseRouter)
app.use('/videos', videosRouter)
app.use("/admin", studentDataRouter)
app.use("/student",studentRouter)

const PORT = process.env.PORT || 4000;
app.listen(PORT, () => {
    console.log(`Server started at ${PORT}`)
})
//nodemon server.js
