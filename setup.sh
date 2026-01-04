#!/bin/bash

echo "🚀 Starting Project Setup (Home, Login, Register)..."

# 1. Clean and Create Directory Structure
echo "📂 Creating component directories..."
rm -rf public src # Reset folders
mkdir -p public/app/home public/app/login public/app/register
mkdir -p public/css public/js public/assets
mkdir -p src

# 2. Initialize NPM
echo "📦 Initializing NPM..."
if [ ! -f package.json ]; then
  npm init -y
fi

# 3. Install Dependencies (Tailwind v4 + Express)
echo "⬇️  Installing dependencies..."
npm install express dotenv firebase
npm install -D tailwindcss @tailwindcss/cli

# 4. Generate Tailwind v4 Configuration
echo "🎨 Configuring Tailwind v4..."
cat > src/input.css <<EOF
@import "tailwindcss";
@source "../public";

@theme {
  --font-sans: "Inter", sans-serif;
}
EOF

# 5. Generate Server (Routing)
cat > server.js <<EOF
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

app.listen(PORT, () => console.log(\`⚡ Server running at http://localhost:\${PORT}\`));
EOF

# 6. Generate Shared Firebase Config
cat > public/js/firebase-config.js <<EOF
import { initializeApp } from "https://www.gstatic.com/firebasejs/11.0.2/firebase-app.js";
import { getFirestore, collection, addDoc, onSnapshot } from "https://www.gstatic.com/firebasejs/11.0.2/firebase-firestore.js";
import { getAuth, createUserWithEmailAndPassword, signInWithEmailAndPassword } from "https://www.gstatic.com/firebasejs/11.0.2/firebase-auth.js";

// TODO: PASTE YOUR KEYS HERE
const firebaseConfig = {
  apiKey: "API_KEY",
  authDomain: "PROJECT_ID.firebaseapp.com",
  projectId: "PROJECT_ID",
  storageBucket: "PROJECT_ID.appspot.com",
  messagingSenderId: "SENDER_ID",
  appId: "APP_ID"
};

const app = initializeApp(firebaseConfig);
export const db = getFirestore(app);
export const auth = getAuth(app);
export { collection, addDoc, onSnapshot, createUserWithEmailAndPassword, signInWithEmailAndPassword };
EOF

# 7. Generate Components

# --- HOME COMPONENT ---
cat > public/app/home/home.html <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - Help Connect</title>
    <link href="../../css/style.css" rel="stylesheet">
</head>
<body class="bg-gray-50 text-gray-900">
    <div class="max-w-5xl mx-auto p-6">
        <nav class="flex justify-between items-center mb-8">
            <h1 class="text-3xl font-bold text-blue-600">Help Connect</h1>
            <div class="space-x-3">
                <a href="/login" class="text-gray-600 hover:text-blue-600 font-medium transition">Login</a>
                <a href="/register" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition">Sign Up</a>
            </div>
        </nav>

        <main id="feed-container" class="grid gap-6 md:grid-cols-2 lg:grid-cols-3">
            <div class="col-span-full text-center py-20 bg-white rounded-xl shadow-sm border border-gray-100">
                <p class="text-gray-400 mb-2">Welcome to the community</p>
                <p class="text-gray-500">Log in to see requests or post help.</p>
            </div>
        </main>
    </div>
    <script type="module" src="./home.js"></script>
</body>
</html>
EOF

cat > public/app/home/home.js <<EOF
console.log('🏠 Home Loaded');
// Future: Load requests here
EOF

# --- LOGIN COMPONENT ---
cat > public/app/login/login.html <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - Help Connect</title>
    <link href="../../css/style.css" rel="stylesheet">
</head>
<body class="bg-gray-100 h-screen flex items-center justify-center p-4">
    <div class="bg-white p-8 rounded-2xl shadow-lg w-full max-w-sm">
        <h2 class="text-2xl font-bold text-center mb-6 text-gray-800">Welcome Back</h2>
        
        <form id="login-form" class="space-y-4">
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Email</label>
                <input type="email" id="email" required class="w-full p-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 outline-none">
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Password</label>
                <input type="password" id="password" required class="w-full p-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 outline-none">
            </div>
            
            <button type="submit" class="w-full py-2.5 bg-blue-600 text-white rounded-lg hover:bg-blue-700 font-medium transition">Login</button>
        </form>

        <p class="text-center text-sm text-gray-500 mt-4">
            Don't have an account? <a href="/register" class="text-blue-600 hover:underline">Register</a>
        </p>
        <p class="text-center mt-4">
             <a href="/" class="text-gray-400 hover:text-gray-600 text-xs">← Back to Home</a>
        </p>
    </div>
    <script type="module" src="./login.js"></script>
</body>
</html>
EOF

cat > public/app/login/login.js <<EOF
import { auth, signInWithEmailAndPassword } from '../../js/firebase-config.js';

document.getElementById('login-form').addEventListener('submit', async (e) => {
    e.preventDefault();
    const email = document.getElementById('email').value;
    const pass = document.getElementById('password').value;

    try {
        await signInWithEmailAndPassword(auth, email, pass);
        alert('Login Successful!');
        window.location.href = '/';
    } catch (error) {
        console.error(error);
        alert('Error: ' + error.message);
    }
});
EOF

# --- REGISTER COMPONENT ---
cat > public/app/register/register.html <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register - Help Connect</title>
    <link href="../../css/style.css" rel="stylesheet">
</head>
<body class="bg-gray-100 h-screen flex items-center justify-center p-4">
    <div class="bg-white p-8 rounded-2xl shadow-lg w-full max-w-sm">
        <h2 class="text-2xl font-bold text-center mb-2 text-gray-800">Join Us</h2>
        <p class="text-center text-gray-500 mb-6 text-sm">Create an account to help others.</p>
        
        <form id="register-form" class="space-y-4">
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Email</label>
                <input type="email" id="email" required class="w-full p-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 outline-none">
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Password</label>
                <input type="password" id="password" required class="w-full p-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 outline-none">
            </div>
            
            <button type="submit" class="w-full py-2.5 bg-green-600 text-white rounded-lg hover:bg-green-700 font-medium transition">Create Account</button>
        </form>

        <p class="text-center text-sm text-gray-500 mt-4">
            Already have an account? <a href="/login" class="text-blue-600 hover:underline">Login</a>
        </p>
         <p class="text-center mt-4">
             <a href="/" class="text-gray-400 hover:text-gray-600 text-xs">← Back to Home</a>
        </p>
    </div>
    <script type="module" src="./register.js"></script>
</body>
</html>
EOF

cat > public/app/register/register.js <<EOF
import { auth, createUserWithEmailAndPassword } from '../../js/firebase-config.js';

document.getElementById('register-form').addEventListener('submit', async (e) => {
    e.preventDefault();
    const email = document.getElementById('email').value;
    const pass = document.getElementById('password').value;

    try {
        await createUserWithEmailAndPassword(auth, email, pass);
        alert('Account Created!');
        window.location.href = '/';
    } catch (error) {
        console.error(error);
        alert('Error: ' + error.message);
    }
});
EOF

# 8. Configure Scripts
echo "⚙️  Configuring scripts..."
npm pkg set scripts.start="node server.js"
npm pkg set scripts.dev="npx @tailwindcss/cli -i ./src/input.css -o ./public/css/style.css --watch"

echo ""
echo "✅ Setup Complete (Home, Login, Register)!"
echo "------------------------------------------------"
echo "1. Run: chmod +x setup_v3.sh && ./setup_v3.sh"
echo "2. Paste Firebase Keys in public/js/firebase-config.js"
echo "3. Run: npm run dev"
echo "4. Run: npm start"
echo "------------------------------------------------"