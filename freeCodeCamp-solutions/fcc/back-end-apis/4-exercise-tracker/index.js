const express = require("express");
const cors = require("cors");
const crypto = require("crypto");
const app = express();

app.use(cors());
app.use(express.urlencoded({ extended: false }));
app.use(express.json());
app.get("/", (req, res) => res.sendFile(__dirname + "/views/index.html"));

// In-memory storage (enough for the freeCodeCamp tests)
const users = [];      // { _id, username }
const exercises = [];  // { userId, description, duration, date: Date }

const newId = () => crypto.randomBytes(12).toString("hex");

app.post("/api/users", (req, res) => {
  const username = req.body.username;
  if (!username) return res.json({ error: "username is required" });
  const user = { username, _id: newId() };
  users.push(user);
  res.json(user);
});

app.get("/api/users", (req, res) => {
  res.json(users.map(({ username, _id }) => ({ username, _id })));
});

app.post("/api/users/:_id/exercises", (req, res) => {
  const user = users.find((u) => u._id === req.params._id);
  if (!user) return res.json({ error: "user not found" });

  const { description } = req.body;
  const duration = Number(req.body.duration);
  if (!description || !Number.isFinite(duration)) {
    return res.json({ error: "description and numeric duration are required" });
  }

  let date = req.body.date ? new Date(req.body.date) : new Date();
  if (isNaN(date.getTime())) date = new Date();

  exercises.push({ userId: user._id, description, duration, date });
  res.json({
    _id: user._id,
    username: user.username,
    date: date.toDateString(),
    duration,
    description,
  });
});

app.get("/api/users/:_id/logs", (req, res) => {
  const user = users.find((u) => u._id === req.params._id);
  if (!user) return res.json({ error: "user not found" });

  const { from, to, limit } = req.query;
  let log = exercises.filter((e) => e.userId === user._id);

  if (from) {
    const f = new Date(from);
    if (!isNaN(f)) log = log.filter((e) => e.date >= f);
  }
  if (to) {
    const t = new Date(to);
    if (!isNaN(t)) log = log.filter((e) => e.date <= t);
  }
  if (limit && Number(limit) > 0) log = log.slice(0, Number(limit));

  res.json({
    _id: user._id,
    username: user.username,
    count: log.length,
    log: log.map((e) => ({
      description: e.description,
      duration: e.duration,
      date: e.date.toDateString(),
    })),
  });
});

const listener = app.listen(process.env.PORT || 3000, () =>
  console.log("Your app is listening on port " + listener.address().port)
);
