import axios from "axios";

const API_URL = "http://localhost:3000/api/pokemon";

export const getPokemonByRegion = async (regionId) => {
  try {
    const res = await axios.get(`${API_URL}/region/${regionId}`);
    return res.data;
  } catch (error) {
    console.error("Error al obtener Pokémon:", error);
    return [];
  }
};
