export default function PokemonCard({ pokemon }) {
  const imgUrl = `https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/${pokemon.numero}.png`;

  return (
    <div
      style={{
        backgroundColor: "#fff",
        borderRadius: "8px",
        boxShadow: "0 4px 8px rgba(0,0,0,0.2)",
        padding: "15px",
        margin: "10px",
        width: "150px",
        textAlign: "center",
        fontFamily: "'Montserrat', sans-serif",
        display: "flex",
        flexDirection: "column",
        alignItems: "center",
      }}
    >
      <p style={{ margin: "0 0 5px 0", color: "#333", fontWeight: "600" }}>#{pokemon.numero}</p>
      <img src={imgUrl} alt={pokemon.nombre} style={{ width: "100px", height: "100px" }} />
      <h3 style={{ margin: "10px 0 0 0", color: "#333", fontWeight: "600" }}>{pokemon.nombre}</h3>
    </div>
  );
}
