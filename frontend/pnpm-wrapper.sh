#!/bin/bash

# pnpm wrapper script to handle permission issues
# This script acts as a replacement for pnpm when there are permission issues

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="$SCRIPT_DIR/pnpm-wrapper.log"

# Function to log messages
log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

# Function to try pnpm and fallback to npm
try_pnpm_or_npm() {
    local cmd="$1"
    shift
    local args="$@"
    
    log_message "Attempting to run: pnpm $cmd $args"
    
    # Try pnpm first
    if command -v pnpm >/dev/null 2>&1; then
        if pnpm "$cmd" $args 2>/dev/null; then
            log_message "Success with pnpm $cmd"
            return 0
        else
            log_message "pnpm $cmd failed, trying npm alternative"
        fi
    else
        log_message "pnpm not found or not executable, using npm"
    fi
    
    # Handle different pnpm commands with npm equivalents
    case "$cmd" in
        "install")
            # Remove pnpm-lock.yaml if it exists to avoid conflicts
            [ -f "$SCRIPT_DIR/pnpm-lock.yaml" ] && rm -f "$SCRIPT_DIR/pnpm-lock.yaml"
            log_message "Running: npm install $args"
            npm install $args
            ;;
        "build")
            log_message "Running: npm run build $args"
            npm run build $args
            ;;
        "dev")
            log_message "Running: npm run dev $args"
            npm run dev $args
            ;;
        "start")
            log_message "Running: npm start $args"
            npm start $args
            ;;
        "preview")
            log_message "Running: npm run preview $args"
            npm run preview $args
            ;;
        "run")
            log_message "Running: npm run $args"
            npm run $args
            ;;
        *)
            log_message "Running: npm run $cmd $args"
            npm run "$cmd" $args
            ;;
    esac
}

# Main execution
if [ $# -eq 0 ]; then
    log_message "No arguments provided to pnpm wrapper"
    exit 1
fi

try_pnpm_or_npm "$@"