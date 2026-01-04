const fs = require('fs');
const path = require('path');

const componentName = process.argv[2];

if (!componentName) {
    console.error("❌ Please provide a component name. Example: node generate.js profile");
    process.exit(1);
}

// 1. Determine the path (Context-aware)
const currentDir = process.cwd();
let targetBaseDir;

if (currentDir.includes('public/app')) {
    targetBaseDir = currentDir; // If inside public/app, create here
} else {
    targetBaseDir = path.join(__dirname, 'public', 'app'); // Otherwise, default to public/app
}

const componentDir = path.join(targetBaseDir, componentName);

// 2. Create the directory
if (!fs.existsSync(componentDir)) {
    fs.mkdirSync(componentDir, { recursive: true });
} else {
    console.error(`❌ Component "${componentName}" already exists at ${componentDir}`);
    process.exit(1);
}

// 3. Create boilerplate HTML
const htmlContent = `<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>${componentName} - Altruista</title>
    <link href="../../css/style.css" rel="stylesheet">
</head>
<body class="bg-gray-50 p-6">
    <div class="max-w-4xl mx-auto">
        <h1 class="text-3xl font-bold text-blue-600">${componentName} Component</h1>
        <p class="mt-4 text-gray-600">Generated successfully.</p>
        <a href="/" class="text-blue-500 underline mt-4 block">Volver al Inicio</a>
    </div>
    <script type="module" src="./${componentName}.js"></script>
</body>
</html>`;

// 4. Create boilerplate JS
const jsContent = `import { db, auth } from '../../js/firebase-config.js';

console.log('${componentName} component logic initialized');`;

fs.writeFileSync(path.join(componentDir, `${componentName}.html`), htmlContent);
fs.writeFileSync(path.join(componentDir, `${componentName}.js`), jsContent);

// 5. Update firebase.json
const firebaseJsonPath = path.join(__dirname, 'firebase.json');
if (fs.existsSync(firebaseJsonPath)) {
    const firebaseConfig = JSON.parse(fs.readFileSync(firebaseJsonPath, 'utf8'));

    // Add new rewrite
    const newRewrite = {
        source: `/${componentName}`,
        destination: `/app/${componentName}/${componentName}.html`
    };

    // Check if rewrite already exists to avoid duplicates
    const exists = firebaseConfig.hosting.rewrites.some(r => r.source === newRewrite.source);

    if (!exists) {
        firebaseConfig.hosting.rewrites.push(newRewrite);
        fs.writeFileSync(firebaseJsonPath, JSON.stringify(firebaseConfig, null, 2));
        console.log(`✅ Rewrite added to firebase.json for /${componentName}`);
    }
}

console.log(`🚀 Component "${componentName}" created successfully at ${componentDir}`);