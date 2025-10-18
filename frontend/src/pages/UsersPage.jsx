import { useEffect, useState } from "react";
import { getAllUsers } from "../api/usersApi";
import PokemonCard from "../components/PokemonCard";

export default function UsersPage() {
  const [users, setUsers] = useState([]);
  const [search, setSearch] = useState("");

  useEffect(() => {
    async function fetchUsers() {
      const data = await getAllUsers();
      setUsers(data);
    }
    fetchUsers();
  }, []);

  const filteredUsers = users.filter(u =>
    u.nombre.toLowerCase().includes(search.toLowerCase())
  );

  return (
    <div style={{ padding: "20px", textAlign: "center" }}>
      <h1 style={{ marginBottom: "20px", color: "#333" }}>Entrenadores</h1>

      <input
        type="text"
        placeholder="Buscar entrenador..."
        value={search}
        onChange={(e) => setSearch(e.target.value)}
        style={{
          padding: "15px",
          width: "500px",
          borderRadius: "5px",
          border: "1px solid #ccc",
          marginBottom: "15px",
          fontSize: "16px",
        }}
      />

      {filteredUsers.length === 0 && (
        <p>No se encontraron entrenadores</p>
      )}

      {filteredUsers.map((user) => (
        <div
          key={user._id}
          style={{
            marginBottom: "40px",
          }}
        >
          <h2 style={{ color: "#333", marginBottom: "15px" }}>
            {user.nombre.toUpperCase()}
          </h2>

          <div
            style={{
              display: "flex",
              justifyContent: "center",
              flexWrap: "wrap",
            }}
          >
            {user.equipo.map((pokemon) => (
              <PokemonCard
                key={pokemon.numero}
                pokemon={{ ...pokemon, nombre: pokemon.pokemon }}
              />
            ))}
          </div>
        </div>
      ))}
    </div>
  );
}
