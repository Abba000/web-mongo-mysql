// Controlador
import { getPokemonByRegion } from "../services/pokemonService.js";

export async function fetchPokemonByRegion(req, res) {
  try {
    // req.params.region viene como string, lo convertimos a número
    const regionID = parseInt(req.params.region, 10);

    // Validamos que sea un número válido
    if (isNaN(regionID)) {
      return res.status(400).json({ message: "ID de región inválido" });
    }

    const data = await getPokemonByRegion(regionID);

    if (!data || data.length === 0) {
      return res.status(404).json({ message: "No se encontraron pokémon en esta región" });
    }

    res.json(data);
  } catch (error) {
    console.error("Error en fetchPokemonByRegion:", error);
    res.status(500).json({ message: "Error interno del servidor" });
  }
}
