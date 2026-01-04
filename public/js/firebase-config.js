// 1. Import from the Web (CDN) so browsers can understand it without a bundler
import { initializeApp } from "https://www.gstatic.com/firebasejs/11.0.2/firebase-app.js";
import { getFirestore, collection, addDoc, onSnapshot } from "https://www.gstatic.com/firebasejs/11.0.2/firebase-firestore.js";
import { getAuth, createUserWithEmailAndPassword, signInWithEmailAndPassword } from "https://www.gstatic.com/firebasejs/11.0.2/firebase-auth.js";

// 2. Your Specific Configuration (from your post)
const firebaseConfig = {
  apiKey: "AIzaSyBUnaZW88lRQEDX8yPsBkdvWueqYCvMR1w",
  authDomain: "yomesumo-123.firebaseapp.com",
  projectId: "yomesumo-123",
  storageBucket: "yomesumo-123.firebasestorage.app",
  messagingSenderId: "857723408086",
  appId: "1:857723408086:web:40de2c737ea3f574cc0377"
};

// 3. Initialize & Export
const app = initializeApp(firebaseConfig);
export const db = getFirestore(app);
export const auth = getAuth(app);

// Export helper functions so other files can use them easily
export { collection, addDoc, onSnapshot, createUserWithEmailAndPassword, signInWithEmailAndPassword };