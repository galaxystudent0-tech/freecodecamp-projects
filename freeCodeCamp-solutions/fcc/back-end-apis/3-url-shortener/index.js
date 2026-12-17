const express = require("express");
const cors = require("cors");
const dns = require("dns");
const app = express();

app.use(cors());
app.use(express.urlencoded({ extended: false }));
app.use(express.json());
app.get("/", (req, res) => res.sendFile(__dirname + "/views/index.html"));
app.get("/api/hello", (req, res) => res.json({ greeting: "hello API" }));

// In-memory storage (enough for the freeCodeCamp tests)
const urls = [];

app.post("/api/shorturl", (req, res) => {
  const original = req.body.url;
  let parsed;
  try {
    parsed = new URL(original);
  } catch {
    return res.json({ error: "invalid url" });
  }
  if (!["http:", "https:"].includes(parsed.protocol)) {
    return res.json({ error: "invalid url" });
  }

  dns.lookup(parsed.hostname, (err) => {
    if (err) return res.json({ error: "invalid url" });
    let index = urls.indexOf(original);
    if (index === -1) {
      urls.push(original);
      index = urls.length - 1;
    }
    res.json({ original_url: original, short_url: index + 1 });
  });
});

app.get("/api/shorturl/:short", (req, res) => {
  const url = urls[Number(req.params.short) - 1];
  if (!url) return res.json({ error: "No short URL found for the given input" });
  res.redirect(url);
});

const listener = app.listen(process.env.PORT || 3000, () =>
  console.log("Your app is listening on port " + listener.address().port)
);
