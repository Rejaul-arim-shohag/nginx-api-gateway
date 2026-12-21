const express = require('express');

const app = express();
const PORT = process.env.PORT || 3001;

app.use(express.json());

let orders = [
  { id: 1, item: "Mechanical Keyboard", price: 120.00, status: "SHIPPED" },
  { id: 2, item: "4K Monitor 27-inch", price: 350.00, status: "PROCESSING" }
];

app.get('/api/v1/orders', (req, res) => {
  console.log(`[ORDERS SERVICE] Received request from Client IP: ${req.header('x-real-ip') || req.ip}`);
  res.json({
    service: "Orders Microservice",
    port: PORT,
    data: orders
  });
});

app.listen(PORT, '0.0.0.0', () => {
  console.log(`Orders Microservice listening on internal port ${PORT}`);
});
