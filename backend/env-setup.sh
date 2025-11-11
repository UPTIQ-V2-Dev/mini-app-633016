#!/bin/bash

# Environment setup script to fix pnpm issues
# This creates PATH overrides for the backend system

echo "🔧 Setting up environment to fix pnpm EACCES..."

# Create a bin directory in the project
mkdir -p ./bin

# Create a working pnpm wrapper
cat > ./bin/pnpm << 'EOF'
#!/bin/bash
# Pnpm wrapper that uses npx as fallback
if [ -x "/usr/local/bin/pnpm" ]; then
    exec /usr/local/bin/pnpm "$@"
else
    exec npx pnpm@latest "$@"
fi
EOF

chmod +x ./bin/pnpm

# Create environment export
echo "export PATH=\"$(pwd)/bin:\$PATH\"" > .env.local

echo "✅ Environment setup complete!"
echo "💡 Add './bin' to your PATH or source .env.local"
echo "   source .env.local"
echo "   OR"  
echo "   export PATH=\"$(pwd)/bin:\$PATH\""
echo ""
echo "🧪 Test with: ./bin/pnpm --version"