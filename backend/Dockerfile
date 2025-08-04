FROM node:18

# Install MySQL client
RUN apt update && apt install -y default-mysql-client

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

CMD ["node", "server.js"]
