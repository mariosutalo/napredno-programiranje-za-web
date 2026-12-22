import express from "express";
// ./ - trenutna mapa, ../ - mapa iznad
import { dbConnection } from "../index.js";
import { appConstants } from "../config/appConstants.js";
import { createHash } from "node:crypto";

export const router = express.Router();

router.get("/", (req, res) => {
  res.render("users", { pageName: "Users" });
});

router.get("/login", (req, res) => {
  res.render("user-login", { pageName: "Login" });
});

router.post("/", async (req, res) => {
  // to do napisati dokumentaciju za prikupljanje vrijednosti sa forme
  const email = req.body.email;
  const password = req.body.password;
  const passwordHash = createHash("sha256").update(password).digest("hex")
  const checkUserCredentialsQuery = `
    select count(*)
    from user
    where email = "${email}"
    and password_hash = "${passwordHash}";
  `
  const [checkCredentialsDbResult] = await dbConnection.query(checkUserCredentialsQuery)
  console.log("hi");
});
