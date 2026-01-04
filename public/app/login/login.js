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
