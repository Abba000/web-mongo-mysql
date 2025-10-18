// Archivo principal que levanta el servidor
import express from "express";
import dotenv from "dotenv";
import cors from "cors"; // <-- IMPORTAR cors
import pokemonRoutes from "./src/routes/pokemonRoutes.js";
import { connectMongo } from "./src/config/mongo.js";
import userRoutes from "./src/routes/userRoutes.js";
import authRoutes from "./src/routes/authRoutes.js";

// Cargamos variables de entorno
dotenv.config();

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware para poder recibir JSON en las peticiones
app.use(express.json());

// -----------------------
// MIDDLEWARE CORS
// -----------------------
app.use(cors()); // permite cualquier origen
// Si querés restringir solo a tu front:
// app.use(cors({ origin: "http://localhost:5173" }));

// Conectar a MongoDB
connectMongo();

// Usamos las rutas definidas en /api/pokemon
app.use("/api/pokemon", pokemonRoutes);
app.use("/api/users", userRoutes);
app.use("/api/auth", authRoutes);

// Levantamos el servidor
app.listen(PORT, () => {
  console.log(`Servidor corriendo en http://localhost:${PORT}`);
});
