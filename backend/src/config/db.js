// Importamos mysql2 y dotenv para poder usar variables de entorno
import mysql from "mysql2/promise";
import dotenv from "dotenv";

// Cargamos variables del archivo .env
dotenv.config();

// Creamos un pool de conexiones para usar en toda la app
const pool = mysql.createPool({
  host: process.env.DB_HOST,           // host de la base de datos
  user: process.env.DB_USER,           // usuario
  password: process.env.DB_PASSWORD,   // contraseña
  database: process.env.DB_NAME,       // nombre de la base de datos
  waitForConnections: true,            // espera si no hay conexión disponible
  connectionLimit: process.env.DB_CONNECTION_LIMIT || 10, // máximo de conexiones
  queueLimit: 0                        // sin límite de espera
});

export default pool;
