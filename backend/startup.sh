#!/bin/sh

echo "⏳ Waiting for MySQL to be ready..."
for i in $(seq 1 10); do
  node -e "
    const net = require('net');
    const client = net.createConnection({ host: process.env.DB_HOST, port: process.env.DB_PORT }, () => {
      console.log('MySQL port is open'); process.exit(0);
    });
    client.on('error', () => process.exit(1));
  "
  echo "  Waiting ($i)..."
  sleep 3
done

echo "🚀 Running data ingestion..."
node ingestMySQL.js

echo "✅ Starting backend server..."
exec node server.js   # <--- this keeps the container running
