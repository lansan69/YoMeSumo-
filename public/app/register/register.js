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
