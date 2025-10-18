import { useEffect, useState } from "react";
import { getPokemonByRegion } from "../api/pokemonApi";
import PokemonCard from "../components/PokemonCard";

export default function PokemonPage() {
  const [pokemonList, setPokemonList] = useState([]);
  const [regionId, setRegionId] = useState(1); // por defecto Kanto
  const [search, setSearch] = useState(""); // estado para el buscador

  // Mapeo de regiones
  const regionNames = {
    1: "Kanto",
    2: "Johto",
    3: "Hoenn",
  };

  useEffect(() => {
    async function fetchData() {
      const data = await getPokemonByRegion(regionId);
      setPokemonList(data);
    }
    fetchData();
  }, [regionId]);

  const buttonStyle = {
    background: "linear-gradient(180deg, #9fda92 0%, #23cfa1 100%)",
    border: "none",
    borderRadius: "50px",
    color: "white",
    fontSize: "16px",
    padding: "10px 20px",
    marginRight: "10px",
    width: "100px",
    cursor: "pointer",
    fontWeight: "bold",
    boxShadow: "0 4px 6px rgba(0,0,0,0.2)",
    transition: "transform 0.2s, box-shadow 0.2s",
  };

  const handleMouseEnter = (e) => {
    e.target.style.transform = "translateY(-2px)";
    e.target.style.boxShadow = "0 6px 10px rgba(0,0,0,0.3)";
  };

  const handleMouseLeave = (e) => {
    e.target.style.transform = "translateY(0)";
    e.target.style.boxShadow = "0 4px 6px rgba(0,0,0,0.2)";
  };

  // Filtrar Pokémon según el buscador
  const filteredPokemon = pokemonList.filter((p) =>
    p.nombre.toLowerCase().includes(search.toLowerCase())
  );

  return (
    <div style={{ textAlign: "center", padding: "20px" }}>
      <h1 style={{color: "#333", margin: "20px"}}>Pokémon de la región de {regionNames[regionId]}</h1>

      <div style={{ margin: "0 0 25px 0" }}>
        <button
          onClick={() => setRegionId(1)}
          style={buttonStyle}
          onMouseEnter={handleMouseEnter}
          onMouseLeave={handleMouseLeave}
        >
          Kanto
        </button>
        <button
          onClick={() => setRegionId(2)}
          style={buttonStyle}
          onMouseEnter={handleMouseEnter}
          onMouseLeave={handleMouseLeave}
        >
          Johto
        </button>
        <button
          onClick={() => setRegionId(3)}
          style={buttonStyle}
          onMouseEnter={handleMouseEnter}
          onMouseLeave={handleMouseLeave}
        >
          Hoenn
        </button>
      </div>

      <input
        type="text"
        placeholder="Buscar Pokémon..."
        value={search}
        onChange={(e) => setSearch(e.target.value)}
        style={{
          padding: "15px",
          width: "500px",
          borderRadius: "5px",
          border: "1px solid #ccc",
          marginBottom: "20px",
          fontSize: "16px",
        }}
      />

      <div style={{ display: "flex", flexWrap: "wrap", justifyContent: "center" }}>
        {filteredPokemon.map((p, index) => (
          <PokemonCard key={index} pokemon={p} />
        ))}
      </div>
    </div>
  );
}
