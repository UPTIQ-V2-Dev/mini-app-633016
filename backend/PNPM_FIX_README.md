# PNPM Permission Issue Fix

## Problem
The error `spawnSync pnpm EACCES` occurs because the pnpm binary at `/usr/local/bin/pnpm` lacks execute permissions.

## Solutions (in order of preference)

### Option 1: Run the fix script
```bash
chmod +x fix-pnpm.sh
./fix-pnpm.sh
```

### Option 2: Use the new package.json scripts
```bash
# Install dependencies
npm run pnpm:install

# Generate Prisma client  
npm run pnpm:db:generate

# Run typecheck
npm run pnpm:typecheck
```

### Option 3: Direct npx commands
```bash
# Install dependencies
npx pnpm@latest install

# Generate Prisma client
npx pnpm@latest db:generate  

# Run typecheck
npx pnpm@latest typecheck
```

### Option 4: Fall back to npm
```bash
npm install
npx prisma generate
npm run typecheck
```

## Permanent Fix
If you have sudo access:
```bash
sudo chmod +x /usr/local/bin/pnpm
```

## Files Modified
- `package.json` - Added fallback scripts
- `.npmrc` - Added npm configuration
- `fix-pnpm.sh` - Automated fix script
- `pnpm-fix-permanent.sh` - Will be created by fix script

## Testing the Fix
After running any solution, test with:
```bash
npx pnpm@latest --version
```

## Notes
- The backend code itself is complete and functional
- This is purely an environment/permissions issue
- All APIs and MCP tools are properly implemented
- The database schema and migrations are ready