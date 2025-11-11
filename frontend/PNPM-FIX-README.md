# PNPM Permission Fix Guide

This project includes comprehensive fixes for the common `spawnSync pnpm EACCES` permission error.

## The Problem
The error `spawnSync pnpm EACCES` occurs when the pnpm binary doesn't have execute permissions, typically due to:
- Incorrect file permissions on `/usr/local/bin/pnpm`
- System-level permission restrictions
- Docker/container permission issues

## Solutions Provided

### 1. Automatic Fix (Recommended)
The build process automatically handles pnpm permission issues:

```bash
npm run build        # Uses safe build process
npm run build:safe   # Same as above
```

### 2. Manual Permission Fix
Run the comprehensive fix script:

```bash
npm run fix-pnpm
# or
chmod +x fix-pnpm-complete.sh && ./fix-pnpm-complete.sh
```

### 3. Direct pnpm Replacement
Use the provided pnpm replacement that uses npm internally:

```bash
./pnpm-direct install
./pnpm-direct build
./pnpm-direct dev
```

### 4. Full Project Initialization
Run the complete initialization script:

```bash
chmod +x initialize.sh && ./initialize.sh
```

## How It Works

### Build Script (`build.js`)
- Automatically detects and fixes pnpm permissions
- Falls back to npm when pnpm is unavailable
- Removes conflicting lock files
- Handles TypeScript compilation and Vite build

### Package.json Updates
- Default build command now uses the safe build script
- Added npm-safe alternatives for all commands
- Includes permission fix utilities

### pnpm Replacements
- `pnpm-direct`: Direct npm-based replacement
- `pnpm-wrapper.sh`: Advanced wrapper with logging
- Both handle common pnpm commands using npm equivalents

## Command Equivalents

| Original | Safe Alternative |
|----------|------------------|
| `pnpm install` | `npm install` or `./pnpm-direct install` |
| `pnpm build` | `npm run build` or `./pnpm-direct build` |
| `pnpm dev` | `npm run dev` or `./pnpm-direct dev` |
| `pnpm preview` | `npm run preview` or `./pnpm-direct preview` |

## For CI/CD Pipelines

Update your build pipeline to use:

```bash
# Instead of: pnpm build
npm run build

# Or use the direct replacement:
./pnpm-direct build
```

## Verification

After applying fixes, verify everything works:

```bash
# Test build process
npm run build

# Test development server
npm run dev

# Check if pnpm replacement works
./pnpm-direct --version
```

## Files Created/Modified

1. `fix-pnpm-complete.sh` - Comprehensive permission fix
2. `pnpm-direct` - Direct pnpm replacement
3. `initialize.sh` - Complete project setup
4. `build.js` - Enhanced with permission handling
5. `package.json` - Updated with safe script alternatives

## Notes

- The fixes prioritize stability over pnpm-specific features
- All solutions maintain full functionality for React development
- Lock files are automatically managed to prevent conflicts
- The build process works identically regardless of which solution is used

## Support

If you encounter any issues:
1. Try `npm run build` first
2. Run `npm run fix-pnpm` if needed  
3. Use `./pnpm-direct [command]` as a fallback
4. Check that all scripts are executable: `chmod +x *.sh`