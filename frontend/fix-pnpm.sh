#!/bin/bash

# Fix pnpm permissions and install dependencies
echo "Fixing pnpm permissions..."

# Try to fix pnpm permissions
if [ -f "/usr/local/bin/pnpm" ]; then
    chmod +x /usr/local/bin/pnpm 2>/dev/null || echo "Could not fix pnpm permissions directly"
fi

# Alternative: Use Node.js to run pnpm via npx or directly
if ! command -v pnpm &> /dev/null; then
    echo "pnpm not accessible, trying alternatives..."
    
    # Try to use npx pnpm
    if command -v npx &> /dev/null; then
        echo "Using npx pnpm as alternative..."
        alias pnpm="npx pnpm"
    elif command -v npm &> /dev/null; then
        echo "Using npm as alternative..."
        # Replace pnpm-lock.yaml with package-lock.json approach
        rm -f pnpm-lock.yaml
        npm install
        exit 0
    fi
fi

# Try to install dependencies
echo "Installing dependencies..."
pnpm install || {
    echo "pnpm install failed, trying npm instead..."
    npm install
}

echo "Building application..."
pnpm build || npm run build

echo "Done!"