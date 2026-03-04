const express = require("express");

const app = express();

app.get("/", (req, res) => {
  res.end("Hello World");
});

app.listen(3000, "0.0.0.0", () => {
  console.log("Server listening on port 3000");
});
