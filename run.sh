#!/usr/bin/env node
const { execSync } = require('child_process');
const path = require('path');

console.log("Starting Dorm Dash Server...");
const serverDir = path.join(__dirname, 'server');

try {
  console.log("Installing dependencies...");
  execSync('npm install', { cwd: serverDir, stdio: 'inherit', shell: true });
  
  console.log("Starting server...");
  execSync('npm start', { cwd: serverDir, stdio: 'inherit', shell: true });
} catch (error) {
  console.error("Failed to start server:", error.message);
  process.exit(1);
}
