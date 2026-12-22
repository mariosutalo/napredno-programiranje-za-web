import express from "express";
// ./ - trenutna mapa, ../ - mapa iznad
import { dbConnection } from "../index.js";
import { appConstants } from "../config/appConstants.js";

export const router = express.Router();

router.get("/", (req, res) => {
  res.render("users", { pageName: "Users" });
});

router.get("/login", (req, res) => {
  res.render("user-login", { pageName: "Login" });
});

router.post("/", (req, res) => {
  // to do napisati dokumentaciju za prikupljanje vrijednosti sa forme
  const email = req.body.email
  const password = req.body.password
  
  console.log("hi");
});
