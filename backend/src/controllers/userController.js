import { findAllUsers } from "../services/userService.js";

export async function getAllUsers(req, res) {
  try {
    const usuarios = await findAllUsers();

    if (!usuarios || usuarios.length === 0) {
      return res.status(404).json({ message: "No se encontraron usuarios" });
    }

    res.json(usuarios);
  } catch (error) {
    console.error("Error en getAllUsers:", error);
    res.status(500).json({ message: "Error interno del servidor" });
  }
}
