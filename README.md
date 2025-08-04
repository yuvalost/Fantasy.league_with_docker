### 🎯 Fantasy Premier League (FPL) Web App  
Created by Yuval Ostrowsky (@yuvalost)

This is a full-stack Fantasy Premier League web app that lets users build their dream team, track player stats, view fixtures, and follow the Premier League season interactively. Built with React, Node.js, PostgreSQL (preferred) or MySQL, and Express. Now includes Docker support for seamless deployment.

---

🧠 What This Website Does  
🌍 Choose a Premier League team and view its players  
🧩 View detailed player stats and recent gameweek performance  
📅 Explore upcoming fixtures with color-coded design  
🧠 Build your own fantasy team in the "My Team" tab  
📈 Visualize player performance with charts (goals, xG, points)  
🔐 (Coming soon) Save your team with user login  
🤖 (Coming soon) AI-driven suggestions for top picks  

---

🔧 Tech Stack  
Frontend: React, React Router DOM, CSS  
Backend: Node.js, Express.js  
Database: PostgreSQL (preferred) or MySQL  
Visualization: Recharts / Chart.js  
Authentication (Planned): JWT  
Other: dotenv, nodemon, Docker, Docker Compose  

---

🌍 Features (Live & Planned)  
✅ Live Now  
- Team selection and squad viewing  
- Player detail view with gameweek stats  
- Fixtures page with club colors and countdowns  
- My Team selection (static for now)  
- Backend APIs connected to PostgreSQL/MySQL  
- Docker support for full stack  
🛠️ In Progress / Planned  
- 📅 Fixture planner with filtering and matchup highlights  
- 📊 Stats charts and radar comparisons  
- 🔐 Save “My Team” with login/auth  
- 🏆 Leaderboards, transfer news ticker  
- 🤖 AI-powered pick suggestions  

---

🗂️ Project Structure  
/frontend
├── /components
│ ├── Header.js
│ ├── PlayerCard.js
│ ├── SmartSuggestions.js
│ └── ...
├── /pages
│ ├── Home.js
│ ├── Players.js
│ ├── PlayerDetail.js
│ ├── Fixtures.js
│ └── MyTeam.js
├── App.js
├── index.js
├── AuthContext.js
├── MyTeam.css
└── ...

/backend
├── server.js
├── db.js
├── /routes
│ ├── auth.js
│ ├── players.js
│ ├── teams.js
│ ├── fixtures.js
│ └── stats.js
├── ingestPlayersAndFixtures.js
├── ingestMySQL.js
├── setupTables.js
├── setupTablesmysql.js
├── scheduler.js
└── ...

/database
├── schema.sql
└── ...

/docker
├── Dockerfile (backend)
├── Dockerfile (frontend)
├── docker-compose.yml
└── ...

.env
README.md
package.json
/frontend
├── /components
│ ├── Header.js
│ ├── PlayerCard.js
│ ├── SmartSuggestions.js
│ └── ...
├── /pages
│ ├── Home.js
│ ├── Players.js
│ ├── PlayerDetail.js
│ ├── Fixtures.js
│ └── MyTeam.js
├── App.js
├── index.js
├── AuthContext.js
├── MyTeam.css
└── ...

/backend
├── server.js
├── db.js
├── /routes
│ ├── auth.js
│ ├── players.js
│ ├── teams.js
│ ├── fixtures.js
│ └── stats.js
├── ingestPlayersAndFixtures.js
├── ingestMySQL.js
├── setupTables.js
├── setupTablesmysql.js
├── scheduler.js
└── ...

/database
├── schema.sql
└── ...

/docker
├── Dockerfile (backend)
├── Dockerfile (frontend)
├── docker-compose.yml
└── ...

.env
README.md
package.json
---
🛠️ Environment Setup  
Create a `.env` file in the `/backend` folder with the following:
DB_DATABASE=fpl_data_db
DB_USER=postgres
DB_PASSWORD=your_password_here
DB_HOST=localhost
DB_PORT=5432

For MySQL:
DB_DATABASE=fpl_data_db
DB_USER=root
DB_PASSWORD=your_password_here
DB_HOST=mysql
DB_PORT=3306

---

📥 Data Ingestion  
Before starting the app, build the database and populate it with data using one of the following scripts:

- For **PostgreSQL**:  

- For **MySQL**:  

---

🚀 Getting Started (Without Docker)

Clone the repo
git clone https://github.com/yuvalost/Fantasy.league_with_docker
cd Fantasy.league_with_docker

Backend setup
cd backend
npm install

Frontend setup
cd ../frontend
npm install

Start backend
cd ../backend
npm start

Start frontend
cd ../frontend
npm start

yaml
Copy
Edit

---

🐳 Getting Started with Docker (Recommended)
Clone the repo
git clone https://github.com/yuvalost/Fantasy.league_with_docker
cd Fantasy.league_with_docker

Start all services (frontend, backend, mysql) using Docker Compose
docker compose up --build

markdown
Copy
Edit

- Frontend: http://localhost:3000  
- Backend: http://localhost:3001  
- MySQL DB: exposed inside containers at `mysql:3306`  

To run ingestion inside the backend container:
docker exec -it fantasyleague-backend-1 node ingestMySQL.js

css
Copy
Edit

To access MySQL manually:
docker exec -it fantasyleague-mysql-1 mysql -uroot -p