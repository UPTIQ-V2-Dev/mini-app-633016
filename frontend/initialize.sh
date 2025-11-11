#!/bin/bash

# Final initialization script to fix all pnpm issues
set -e

echo "🚀 Initializing project with pnpm permission fixes..."

# Make all scripts executable
chmod +x pnpm-direct 2>/dev/null || true
chmod +x pnpm-wrapper.sh 2>/dev/null || true
chmod +x fix-pnpm-complete.sh 2>/dev/null || true
chmod +x build.js 2>/dev/null || true

# Try to fix the original pnpm binary
echo "🔧 Attempting to fix pnpm permissions..."
if [ -f "/usr/local/bin/pnpm" ]; then
    chmod +x /usr/local/bin/pnpm 2>/dev/null || {
        echo "⚠️  Cannot fix original pnpm, using replacement"
        
        # Copy our replacement to the system location
        if [ -w "/usr/local/bin" ]; then
            cp pnpm-direct /usr/local/bin/pnpm-replacement
            chmod +x /usr/local/bin/pnpm-replacement
            echo "✅ Installed pnpm-replacement in /usr/local/bin"
        fi
        
        # Create a local symlink
        ln -sf pnpm-direct pnpm-local 2>/dev/null || true
    }
fi

# Clean up any conflicting lock files
rm -f pnpm-lock.yaml package-lock.json 2>/dev/null || true

# Install dependencies using npm
echo "📦 Installing dependencies with npm..."
npm install

# Test the build process
echo "🏗️  Testing build process..."
node build.js

echo "🎉 Project initialized successfully!"
echo ""
echo "Available commands:"
echo "  npm run build        - Build the project"
echo "  npm run dev          - Start development server"
echo "  ./pnpm-direct build  - Use pnpm replacement"
echo ""