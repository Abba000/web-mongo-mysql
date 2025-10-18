// Servicio que maneja la lógica de consultas a la base de datos
import pool from "../config/db.js";

// Función para obtener Pokémon por región usando el procedimiento almacenado
export async function getPokemonByRegion(regionID) {
  try {
    // Ejecutamos el stored procedure con el nombre de la región como parámetro
    const [rows] = await pool.query("CALL GetPokemonByRegion(?)", [regionID]);

    // MySQL devuelve [result, metadata], por eso accedemos a rows[0]
    return rows[0];
  } catch (error) {
    console.error("Error en getPokemonByRegion:", error);
    throw error; // lanzamos el error para que el controlador lo maneje
  }
}
