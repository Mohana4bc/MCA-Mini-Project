# PortfolioForge — Full Stack Setup Guide
MCA 3rd Sem Mini Project | Mohanapriya K | EC2532251010114

---

## Project Structure

```
portfolio-app/
├── server.js              ← Express server (entry point)
├── package.json           ← Node.js dependencies
├── .env                   ← Environment variables (secrets)
├── db.sql                 ← MySQL database schema
│
├── config/
│   ├── db.js              ← MySQL connection pool
│   └── passport.js        ← Auth strategies (Local, Google, GitHub)
│
├── middleware/
│   └── auth.js            ← Route protection middleware
│
├── routes/
│   ├── auth.js            ← Signup, Login, Logout, OAuth routes
│   └── portfolio.js       ← Portfolio CRUD routes
│
└── public/
    └── index.html         ← Your frontend HTML file (rename portfolio-builder.html)
```

---

## Step-by-Step Setup

### 1. Install Node.js
Download from https://nodejs.org and install (choose LTS version).
Verify: open terminal and run `node -v` — should print a version number.

### 2. Install MySQL
Download MySQL Community Server from https://dev.mysql.com/downloads/mysql/
During setup, set a root password and remember it.

### 3. Set Up the Database
Open MySQL Workbench or MySQL command line and run:
```bash
mysql -u root -p < db.sql
```
This creates the `portfolioforge` database and all tables automatically.

### 4. Install Project Dependencies
Open terminal inside the `portfolio-app` folder and run:
```bash
npm install
```
This installs Express, Passport, bcrypt, mysql2, and all other packages.

### 5. Configure Environment Variables
Open the `.env` file and fill in:
```
DB_PASSWORD=your_actual_mysql_password
SESSION_SECRET=any_long_random_string
JWT_SECRET=another_long_random_string
```
Leave Google/GitHub OAuth fields blank for now (see Step 7 if you want them).

### 6. Add Frontend File
Create a folder called `public` inside `portfolio-app`.
Copy your `portfolio-builder.html` file into it and rename it to `index.html`.
```
portfolio-app/
└── public/
    └── index.html    ← your portfolio-builder.html renamed
```

### 7. Start the Server
```bash
npm run dev      # development mode (auto-restarts on changes)
# or
npm start        # production mode
```
You should see:
```
✅  MySQL connected successfully
🚀  PortfolioForge server running at http://localhost:3000
```

### 8. Open the App
Go to http://localhost:3000 in your browser.

---

## API Endpoints Reference

### Auth
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | /auth/signup | Register with name, email, password |
| POST | /auth/login | Login with email, password |
| GET | /auth/logout | Logout current user |
| GET | /auth/me | Get logged-in user info |
| GET | /auth/google | Start Google OAuth |
| GET | /auth/github | Start GitHub OAuth |

### Portfolio
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | /portfolio/mine | Get your portfolio data |
| PUT | /portfolio/mine | Save portfolio (bio, theme, etc.) |
| POST | /portfolio/mine/publish | Make portfolio public |
| POST | /portfolio/mine/unpublish | Make portfolio private |
| PUT | /portfolio/mine/skills | Replace all skills |
| GET | /portfolio/mine/projects | Get all projects |
| POST | /portfolio/mine/projects | Add a project |
| PUT | /portfolio/mine/projects/:id | Update a project |
| DELETE | /portfolio/mine/projects/:id | Delete a project |
| GET | /portfolio/u/:slug | **Public** — view published portfolio |

---

## Setting Up Google OAuth (Optional)

1. Go to https://console.cloud.google.com
2. Create a new project → APIs & Services → Credentials
3. Create OAuth 2.0 Client ID → Web application
4. Set Authorized redirect URI to: `http://localhost:3000/auth/google/callback`
5. Copy Client ID and Client Secret into `.env`

## Setting Up GitHub OAuth (Optional)

1. Go to https://github.com/settings/developers
2. New OAuth App → set callback URL to: `http://localhost:3000/auth/github/callback`
3. Copy Client ID and Client Secret into `.env`

---

## Testing the API with curl

```bash
# Signup
curl -X POST http://localhost:3000/auth/signup \
  -H "Content-Type: application/json" \
  -d '{"name":"Mohanapriya","email":"moh@test.com","password":"test123"}'

# Login
curl -X POST http://localhost:3000/auth/login \
  -H "Content-Type: application/json" \
  -c cookies.txt \
  -d '{"email":"moh@test.com","password":"test123"}'

# Save portfolio
curl -X PUT http://localhost:3000/portfolio/mine \
  -H "Content-Type: application/json" \
  -b cookies.txt \
  -d '{"theme":"ocean","bio":"Developer & MCA student","job_title":"Full Stack Developer"}'

# Save skills
curl -X PUT http://localhost:3000/portfolio/mine/skills \
  -H "Content-Type: application/json" \
  -b cookies.txt \
  -d '{"skills":["HTML5","CSS3","JavaScript","Node.js","MySQL"]}'

# Publish
curl -X POST http://localhost:3000/portfolio/mine/publish -b cookies.txt

# View public portfolio
curl http://localhost:3000/portfolio/u/mohanapriya-1
```
