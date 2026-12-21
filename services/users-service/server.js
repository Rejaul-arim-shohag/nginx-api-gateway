const express = require('express');

const app = express();
const PORT = process.env.PORT || 3002;

app.use(express.json());

const users = [
  { id: 10, name: "Alice Johnson", role: "Engineering Lead", email: "alice@example.com" },
  { id: 11, name: "Bob Smith", role: "Site Reliability Engineer", email: "bob@example.com" }
];

app.get('/api/v1/users', (req, res) => {
  console.log(`[USERS SERVICE] Received request from Client IP: ${req.header('x-real-ip') || req.ip}`);
  res.json({
    service: "Users Microservice",
    port: PORT,
    data: users
  });
});

app.listen(PORT, '0.0.0.0', () => {
  console.log(`Users Microservice listening on internal port ${PORT}`);
});
