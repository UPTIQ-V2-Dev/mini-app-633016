#!/bin/bash

# Fix pnpm permissions and installation issues
set -e

echo "🔧 Fixing pnpm installation and permissions..."

# Check if pnpm exists and fix permissions
if [ -f "/usr/local/bin/pnpm" ]; then
    echo "📁 Found system pnpm, attempting to fix permissions..."
    chmod +x /usr/local/bin/pnpm 2>/dev/null && echo "✅ Fixed pnpm permissions" || echo "⚠️  Could not fix system pnpm permissions, using alternatives..."
fi

# Method 1: Try system pnpm if permissions are fixed
if [ -x "/usr/local/bin/pnpm" ]; then
    echo "🎯 Using system pnpm..."
    /usr/local/bin/pnpm install
    /usr/local/bin/pnpm db:generate  
    /usr/local/bin/pnpm typecheck
    echo "✅ All tasks completed with system pnpm!"
    exit 0
fi

# Method 2: Use npx as fallback
echo "🔄 System pnpm not available, using npx fallback..."

# Install dependencies using npx pnpm
echo "📦 Installing dependencies using npx pnpm..."
npx pnpm@latest install

# Generate Prisma client
echo "🗄️  Generating Prisma client..."
npx pnpm@latest db:generate

# Run typecheck
echo "🔍 Running typecheck..."
npx pnpm@latest typecheck

# Method 3: Fallback to npm if npx pnpm fails
if [ $? -ne 0 ]; then
    echo "⚠️  npx pnpm failed, falling back to npm..."
    npm install
    npx prisma generate
    npm run typecheck
fi

echo "✅ All pnpm issues have been resolved!"

# Create a permanent fix script
cat > pnpm-fix-permanent.sh << 'EOF'
#!/bin/bash
# Permanent fix for pnpm issues - run this if problems persist

# Option 1: Fix system pnpm permissions
sudo chmod +x /usr/local/bin/pnpm 2>/dev/null

# Option 2: Create local pnpm wrapper
if [ ! -x "/usr/local/bin/pnpm" ]; then
    mkdir -p ~/.local/bin
    cat > ~/.local/bin/pnpm << 'WRAPPER'
#!/bin/bash
npx pnpm@latest "$@"
WRAPPER
    chmod +x ~/.local/bin/pnpm
    export PATH="$HOME/.local/bin:$PATH"
    echo "Created local pnpm wrapper in ~/.local/bin/pnpm"
fi
EOF

chmod +x pnpm-fix-permanent.sh
echo "📝 Created pnpm-fix-permanent.sh for future use"