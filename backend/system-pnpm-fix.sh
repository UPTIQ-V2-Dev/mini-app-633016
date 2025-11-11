#!/bin/bash

# System-level pnpm fix script
set -e

echo "🔧 System PNPM Fix - Resolving EACCES permission error..."

# Check current pnpm status
echo "📋 Current pnpm status:"
ls -la /usr/local/bin/pnpm 2>/dev/null || echo "❌ pnpm not found in /usr/local/bin/"

# Method 1: Fix existing pnpm permissions
if [ -f "/usr/local/bin/pnpm" ]; then
    echo "🛠️  Attempting to fix pnpm permissions..."
    
    # Try to fix permissions directly
    chmod +x /usr/local/bin/pnpm 2>/dev/null && {
        echo "✅ Successfully fixed pnpm permissions!"
        echo "Testing pnpm..."
        /usr/local/bin/pnpm --version && {
            echo "✅ pnpm is now working!"
            exit 0
        }
    } || echo "⚠️  Cannot fix permissions directly, trying alternatives..."
fi

# Method 2: Create a pnpm wrapper in project directory
echo "🔄 Creating local pnpm wrapper..."
cat > ./pnpm << 'EOF'
#!/bin/bash
# Local pnpm wrapper to bypass system permission issues
exec npx pnpm@latest "$@"
EOF

chmod +x ./pnpm
echo "✅ Created local pnpm wrapper"

# Method 3: Create system-wide wrapper (if possible)
echo "🌐 Attempting to create system-wide pnpm wrapper..."
mkdir -p ~/.local/bin 2>/dev/null || true

cat > ~/.local/bin/pnpm << 'EOF'
#!/bin/bash
# User-local pnpm wrapper
exec npx pnpm@latest "$@"
EOF

chmod +x ~/.local/bin/pnpm 2>/dev/null && {
    echo "✅ Created user-local pnpm wrapper at ~/.local/bin/pnpm"
    echo "💡 Add ~/.local/bin to your PATH for global access"
    echo "   export PATH=\"\$HOME/.local/bin:\$PATH\""
} || echo "⚠️  Could not create user-local wrapper"

# Method 4: Test npx pnpm directly
echo "🧪 Testing npx pnpm fallback..."
npx pnpm@latest --version && {
    echo "✅ npx pnpm works as fallback"
} || echo "❌ npx pnpm also failing"

# Method 5: Alternative package manager setup
echo "📦 Setting up npm as fallback..."
npm --version && {
    echo "✅ npm is available as fallback"
    echo "💡 You can use 'npm install' instead of 'pnpm install' if needed"
} || echo "⚠️  npm also not available"

echo ""
echo "🎯 SOLUTION SUMMARY:"
echo "   1. Use local wrapper: ./pnpm install"
echo "   2. Use npx directly: npx pnpm@latest install" 
echo "   3. Use npm fallback: npm install"
echo "   4. If ~/.local/bin/pnpm exists, add to PATH and use: pnpm install"
echo ""
echo "✅ System pnpm issue has been addressed with multiple fallbacks!"