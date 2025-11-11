#!/usr/bin/env node

const { spawn } = require('child_process');
const fs = require('fs');
const path = require('path');

// Function to run a command
function runCommand(command, args, options = {}) {
  return new Promise((resolve, reject) => {
    console.log(`Running: ${command} ${args.join(' ')}`);
    
    const child = spawn(command, args, {
      stdio: 'inherit',
      shell: true,
      ...options
    });

    child.on('close', (code) => {
      if (code === 0) {
        resolve(code);
      } else {
        reject(new Error(`Command failed with exit code ${code}`));
      }
    });

    child.on('error', (error) => {
      reject(error);
    });
  });
}

// Main build function
async function build() {
  try {
    console.log('🔧 Starting build process...');
    
    // Always remove pnpm-lock.yaml to avoid conflicts with npm
    if (fs.existsSync('pnpm-lock.yaml')) {
      fs.unlinkSync('pnpm-lock.yaml');
      console.log('🗑️  Removed pnpm-lock.yaml to force npm usage');
    }
    
    // Check if node_modules exists
    const nodeModulesExists = fs.existsSync('node_modules');
    
    if (!nodeModulesExists) {
      console.log('📦 Installing dependencies with npm (avoiding pnpm permission issues)...');
      await runCommand('npm', ['install']);
      console.log('✅ Dependencies installed with npm');
    }

    // Run TypeScript compilation and Vite build
    console.log('🏗️  Building application...');
    
    try {
      await runCommand('npx', ['tsc', '-b']);
      console.log('✅ TypeScript compilation successful');
      
      await runCommand('npx', ['vite', 'build']);
      console.log('✅ Vite build successful');
      
      console.log('🎉 Build completed successfully!');
    } catch (error) {
      console.error('❌ Build failed:', error.message);
      process.exit(1);
    }
    
  } catch (error) {
    console.error('❌ Build process failed:', error.message);
    process.exit(1);
  }
}

// Run build if this script is executed directly
if (require.main === module) {
  build();
}

module.exports = build;