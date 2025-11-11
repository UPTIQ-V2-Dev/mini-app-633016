#!/bin/bash

# Script to completely setup the project with npm only, avoiding pnpm issues

set -e

echo "🔧 Setting up project with npm only (avoiding pnpm permission issues)..."

# Remove pnpm lock file if it exists
if [ -f "pnpm-lock.yaml" ]; then
    rm -f pnpm-lock.yaml
    echo "🗑️  Removed pnpm-lock.yaml"
fi

# Create a .npmrc file to ensure npm is used
echo "prefer-npm=true" > .npmrc
echo "📝 Created .npmrc to prefer npm"

# Install dependencies with npm
echo "📦 Installing dependencies with npm..."
npm install

# Run the build
echo "🏗️  Building the application..."
npm run build

echo "✅ Setup completed successfully with npm!"
echo "💡 The project is now configured to use npm instead of pnpm"

# Create a flag file to indicate npm setup
echo "$(date)" > .npm-setup-complete
echo "📋 Created setup completion flag"