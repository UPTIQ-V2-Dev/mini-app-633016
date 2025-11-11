#!/usr/bin/env node

const { execSync } = require('child_process');
const fs = require('fs');

console.log('🔧 Starting build process with permission fix...');

try {
  // Fix pnpm permissions
  try {
    const pnpmPath = '/usr/local/bin/pnpm';
    if (fs.existsSync(pnpmPath)) {
      console.log('🔧 Fixing pnpm permissions...');
      execSync(`chmod +x ${pnpmPath}`, { stdio: 'inherit' });
      console.log('✅ pnpm permissions fixed');
    }
  } catch (error) {
    console.log('⚠️ Could not fix pnpm permissions, using npm fallback');
  }

  // Remove pnpm-lock.yaml to avoid conflicts
  if (fs.existsSync('pnpm-lock.yaml')) {
    fs.unlinkSync('pnpm-lock.yaml');
    console.log('🗑️ Removed pnpm-lock.yaml');
  }

  // Install dependencies if node_modules doesn't exist
  if (!fs.existsSync('node_modules')) {
    console.log('📦 Installing dependencies...');
    execSync('npm install', { stdio: 'inherit' });
  }

  // Run build
  console.log('🏗️ Building application...');
  execSync('npx tsc -b', { stdio: 'inherit' });
  execSync('npx vite build', { stdio: 'inherit' });
  
  console.log('🎉 Build completed successfully!');
  
} catch (error) {
  console.error('❌ Build failed:', error.message);
  process.exit(1);
}