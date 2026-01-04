const express = require('express');
const path = require('path');
const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());
app.use(express.static('public'));

// --- Component Routes ---

// 1. Home (Main Page)
app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'public/app/home/home.html'));
});

// 2. Login
app.get('/login', (req, res) => {
    res.sendFile(path.join(__dirname, 'public/app/login/login.html'));
});

// 3. Register
app.get('/register', (req, res) => {
    res.sendFile(path.join(__dirname, 'public/app/register/register.html'));
});

app.listen(PORT, () => console.log(`⚡ Server running at http://localhost:${PORT}`));
