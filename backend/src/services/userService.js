import User from "../models/user.js";

export async function findAllUsers() {
  try {
    // Equivalente a: SELECT * FROM usuarios;
    const users = await User.find();
    return users;
  } catch (error) {
    console.error("Error en findAllUsers:", error);
    throw error;
  }
}
