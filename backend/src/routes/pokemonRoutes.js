// Definimos las rutas de la API
import { Router } from "express";
import { fetchPokemonByRegion } from "../controllers/pokemonController.js";

const router = Router();

// Ruta para obtener todos los Pokémon de una región
// Ejemplo: GET /api/pokemon/region/Kanto
router.get("/region/:region", fetchPokemonByRegion);

export default router;
