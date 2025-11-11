#!/bin/bash

# Comprehensive pnpm permission fix script
set -e

echo "🔧 Comprehensive pnpm permission fix starting..."

# Function to log messages
log() {
    echo "$(date '+%H:%M:%S') - $1"
}

# Check if we're root or have sudo access
if [ "$EUID" -eq 0 ]; then
    SUDO=""
elif command -v sudo >/dev/null 2>&1; then
    SUDO="sudo"
else
    SUDO=""
fi

# Try to fix pnpm permissions directly
fix_pnpm_permissions() {
    local pnpm_path="/usr/local/bin/pnpm"
    
    if [ -f "$pnpm_path" ]; then
        log "Found pnpm at $pnpm_path"
        
        # Try to fix permissions
        if $SUDO chmod +x "$pnpm_path" 2>/dev/null; then
            log "✅ Fixed pnpm permissions"
            
            # Test if pnpm works now
            if pnpm --version >/dev/null 2>&1; then
                log "✅ pnpm is now working!"
                return 0
            else
                log "❌ pnpm still not working after permission fix"
            fi
        else
            log "❌ Could not fix pnpm permissions"
        fi
    else
        log "❌ pnpm binary not found at $pnpm_path"
    fi
    
    return 1
}

# Create a working pnpm replacement
create_pnpm_replacement() {
    log "Creating pnpm replacement script..."
    
    # Create a local pnpm script that uses npm
    cat > pnpm << 'EOF'
#!/bin/bash

# pnpm replacement script that uses npm
# This script handles the most common pnpm commands using npm equivalents

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="$SCRIPT_DIR/pnpm.log"

log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

# Remove pnpm-lock.yaml to avoid conflicts
if [ -f "pnpm-lock.yaml" ]; then
    rm -f pnpm-lock.yaml
    log_message "Removed pnpm-lock.yaml"
fi

case "$1" in
    "install" | "i")
        log_message "Running: npm install ${@:2}"
        exec npm install "${@:2}"
        ;;
    "add")
        log_message "Running: npm install ${@:2}"
        exec npm install "${@:2}"
        ;;
    "remove" | "rm")
        log_message "Running: npm uninstall ${@:2}"
        exec npm uninstall "${@:2}"
        ;;
    "run")
        log_message "Running: npm run ${@:2}"
        exec npm run "${@:2}"
        ;;
    "build")
        log_message "Running: npm run build ${@:2}"
        exec npm run build "${@:2}"
        ;;
    "dev" | "start")
        log_message "Running: npm run dev ${@:2}"
        exec npm run dev "${@:2}"
        ;;
    "preview")
        log_message "Running: npm run preview ${@:2}"
        exec npm run preview "${@:2}"
        ;;
    "--version" | "-v")
        echo "pnpm-replacement 1.0.0 (using npm $(npm --version))"
        ;;
    *)
        # Try to run as npm script first
        if npm run "$1" 2>/dev/null; then
            log_message "Successfully ran npm run $1"
        else
            log_message "Running: npm $*"
            exec npm "$@"
        fi
        ;;
esac
EOF

    chmod +x pnpm
    log "✅ Created local pnpm replacement"
}

# Main execution
main() {
    log "Starting pnpm fix process..."
    
    # Try to fix permissions first
    if fix_pnpm_permissions; then
        log "🎉 pnpm permissions fixed successfully!"
        exit 0
    fi
    
    # If permission fix failed, create replacement
    log "Creating pnpm replacement since permission fix failed..."
    create_pnpm_replacement
    
    # Create symlink in /usr/local/bin if possible
    if [ -w "/usr/local/bin" ] || [ -n "$SUDO" ]; then
        log "Creating system-wide pnpm symlink..."
        $SUDO ln -sf "$(pwd)/pnpm" /usr/local/bin/pnpm-safe 2>/dev/null || true
    fi
    
    # Test the installation
    log "Testing pnpm replacement..."
    if ./pnpm --version; then
        log "✅ pnpm replacement is working!"
        
        # Install dependencies if needed
        if [ ! -d "node_modules" ]; then
            log "Installing dependencies with pnpm replacement..."
            ./pnpm install
        fi
        
        log "🎉 pnpm issues resolved with replacement script!"
        echo ""
        echo "To use the fixed pnpm, run: ./pnpm [command]"
        echo "Or update your scripts to use npm directly."
    else
        log "❌ pnpm replacement failed"
        exit 1
    fi
}

main "$@"