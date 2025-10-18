// components/Navbar.jsx
import { Link } from "react-router-dom";

export default function Navbar() {
  const navStyle = {
    background: "linear-gradient(180deg, #9fda92 0%, #23cfa1 100%)",
    padding: "15px",
    display: "flex",
    justifyContent: "center",
    alignItems: "center",
    boxShadow: "0 4px 6px rgba(0,0,0,0.2)",
  };

  const buttonStyle = {
    background: "white",
    border: "none",
    borderRadius: "25px",
    color: "#23cfa1",
    fontSize: "16px",
    fontWeight: "bold",
    padding: "10px 20px",
    margin: "0 5px",
    cursor: "pointer",
    textDecoration: "none",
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
    <nav style={navStyle}>
      <Link
        to="/pokemon"
        style={buttonStyle}
        onMouseEnter={handleMouseEnter}
        onMouseLeave={handleMouseLeave}
      >
        Pokémones
      </Link>
      <Link
        to="/users"
        style={buttonStyle}
        onMouseEnter={handleMouseEnter}
        onMouseLeave={handleMouseLeave}
      >
        Entrenadores
      </Link>
      <Link
        to="/login"
        style={buttonStyle}
        onMouseEnter={handleMouseEnter}
        onMouseLeave={handleMouseLeave}
      >
        Salir
      </Link>
    </nav>
  );
}
