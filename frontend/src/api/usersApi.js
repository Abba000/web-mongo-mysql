import axios from "axios";

const USERS_API_URL = "http://localhost:3000/api/users";
const AUTH_API_URL = "http://localhost:3000/api/auth";

export const getAllUsers = async () => {
  try {
    const res = await axios.get(`${USERS_API_URL}`);
    return res.data;
  } catch (error) {
    console.error("Error al obtener Usuarios:", error);
    return [];
  }
};

export const loginUser = async (nombre, password) => {
  try {
    const res = await axios.post(`${AUTH_API_URL}/login`, {
      nombre,
      password,
    });
    return res.data; // debería devolver { token: "..." }
  } catch (error) {
    console.error("Error en login:", error.response?.data || error.message);
    return null;
  }
};
