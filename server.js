"use strict";

const express = require("express");
const path = require("path");

const app = express();
const PORT = process.env.PORT || 3000;

const APP_NAME = "LINGO QUESTly";
const APP_VERSION = "5.0.0.0.0";

app.disable("x-powered-by");

app.use(express.json({ limit: "1mb" }));

// API health
app.get("/api/health", (req, res) => {
  res.json({
    app: APP_NAME,
    version: APP_VERSION,
    status: "ok",
    timestamp: new Date().toISOString()
  });
});

// API version
app.get("/api/version", (req, res) => {
  res.json({
    app: APP_NAME,
    version: APP_VERSION,
    apiVersion: "1.0.0"
  });
});

// Block private project files
app.use((req, res, next) => {
  const blocked = [
    "/migrations",
    "/functions",
    "/node_modules",
    "/.git",
    "/package.json",
    "/package-lock.json",
    "/server.js"
  ];

  if (blocked.some(p => req.path === p || req.path.startsWith(p + "/"))) {
    return res.sendStatus(404);
  }

  next();
});

// Frontend
app.use(express.static(path.join(__dirname), {
  index: "index.html",
  dotfiles: "deny"
}));

// Unknown API routes
app.use("/api", (req, res) => {
  res.status(404).json({
    error: "API endpoint not found"
  });
});

// General 404
app.use((req, res) => {
  res.status(404).send("Page not found");
});

app.listen(PORT, "0.0.0.0", () => {
  console.log(`${APP_NAME} server running on port ${PORT}`);
});
