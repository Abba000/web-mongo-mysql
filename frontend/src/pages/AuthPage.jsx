import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { loginUser } from "../api/usersApi";

export default function LoginPage() {
  const [nombre, setNombre] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState("");
  const navigate = useNavigate();

  const handleLogin = async (e) => {
    e.preventDefault();
    setError("");
    const res = await loginUser(nombre, password);

    if (res?.token) {
      localStorage.setItem("token", res.token);
      navigate("/", { replace: true });
    } else {
      setError("Usuario o contraseña incorrectos");
    }
  };

  const inputStyle = {
    padding: "15px",
    width: "100%",
    borderRadius: "5px",
    border: "1px solid #ccc",
    marginBottom: "20px",
    fontSize: "16px",
    boxSizing: "border-box",
  };

  const buttonStyle = {
    background: "linear-gradient(180deg, #9fda92 0%, #23cfa1 100%)",
    border: "none",
    borderRadius: "50px",
    width: "200px",
    color: "white",
    fontSize: "16px",
    padding: "12px 25px",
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

  return (
    <div
      style={{
        minHeight: "100vh",
        display: "flex",
        justifyContent: "center",
        alignItems: "center",
        background: "#f5f5f5",
        padding: "20px",
      }}
    >
      <div
        style={{
          background: "white",
          borderRadius: "15px",
          padding: "30px",
          textAlign: "center",
          boxShadow: "0 8px 20px rgba(0,0,0,0.15)",
          maxWidth: "400px",
          width: "100%",
        }}
      >
        <img
          src="https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/330.png"
          alt="Pokémon"
          style={{ width: "150px", marginBottom: "0px" }}
        />
        <h1 style={{ color: "#333", margin: "10px 0" }}>Bienvenido</h1>
        <p style={{ color: "#666", marginBottom: "40px" }}>
          Inicia sesión para continuar
        </p>
        <form onSubmit={handleLogin}>
          <input
            type="text"
            placeholder="Nombre"
            value={nombre}
            onChange={(e) => setNombre(e.target.value)}
            style={inputStyle}
          />
          <br />
          <input
            type="password"
            placeholder="Contraseña"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            style={inputStyle}
          />
          <br />
          <button
            type="submit"
            style={buttonStyle}
            onMouseEnter={handleMouseEnter}
            onMouseLeave={handleMouseLeave}
          >
            Ingresar
          </button>
        </form>
        {error && (
          <p style={{ color: "red", marginTop: "15px", fontWeight: "bold" }}>
            {error}
          </p>
        )}
      </div>
    </div>
  );
}
