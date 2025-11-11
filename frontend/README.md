# MyApp - React Dashboard Application

A modern React application built with React 19, TypeScript, Tailwind CSS v4, and Shadcn/ui components.

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- npm or pnpm

### Installation & Setup

If you encounter pnpm permission issues (EACCES error), use npm instead:

```bash
# Remove pnpm lock file
rm -f pnpm-lock.yaml

# Install with npm
npm install

# Build the application  
npm run build

# Start development server
npm run dev
```

### Using pnpm (if permissions are fixed)
```bash
# Install dependencies
pnpm install

# Start development server
pnpm dev

# Build for production
pnpm build
```

## 📁 Project Structure

```
src/
├── components/          # Reusable UI components
│   ├── ui/             # Shadcn/ui components
│   └── layout/         # Layout components (Navbar, Footer, etc.)
├── pages/              # Page components
│   ├── auth/           # Authentication pages
│   └── ...
├── hooks/              # Custom React hooks
├── lib/                # Utility libraries
├── services/           # API service functions
├── types/              # TypeScript type definitions
└── styles/             # Global styles
```

## 🔧 Features

- ✅ **Authentication System** - Login/Register with protected routes
- ✅ **Dashboard** - Analytics cards and activity feed
- ✅ **Profile Management** - User profile editing and settings
- ✅ **Theme Support** - Light/dark mode toggle
- ✅ **Responsive Design** - Mobile-first approach
- ✅ **Type Safety** - Full TypeScript support
- ✅ **Modern Stack** - React 19, Vite, Tailwind v4

## 🎨 UI Components

Built with [Shadcn/ui](https://ui.shadcn.com/) components:
- Cards, Buttons, Forms
- Navigation, Dropdowns
- Modals, Alerts
- Data Tables, Charts (ready for integration)

## 🔒 Authentication

The app includes a complete authentication system:
- Login/Register forms with validation
- Protected routes
- User session management
- Mock authentication (ready for backend integration)

**Demo Credentials:**
- Email: `demo@example.com`
- Password: `password` (any password works in demo mode)

## 🚀 Deployment

```bash
# Build for production
npm run build

# Preview production build
npm run preview
```

## 🧪 Testing

```bash
# Run tests
npm test

# Run tests with UI
npm run test:ui

# Generate coverage report
npm run test:coverage
```

## 📝 Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run preview` - Preview production build
- `npm run eslint` - Run ESLint
- `npm run prettier` - Format code
- `npm test` - Run tests

## 🔧 Troubleshooting

### pnpm Permission Issues

If you see `spawnSync pnpm EACCES` error:

1. **Use npm instead:**
   ```bash
   rm pnpm-lock.yaml
   npm install
   npm run build
   ```

2. **Fix pnpm permissions (if possible):**
   ```bash
   chmod +x /usr/local/bin/pnpm
   ```

3. **Use npx as fallback:**
   ```bash
   npx pnpm install
   npx pnpm build
   ```

## 🎯 Next Steps

The application is ready for:
- Backend API integration
- Real authentication system
- Database integration
- Advanced features (notifications, file uploads, etc.)

## 🛠️ Tech Stack

- **React 19** - Latest React with concurrent features
- **TypeScript** - Type-safe development
- **Vite** - Lightning-fast build tool
- **Tailwind CSS v4** - Utility-first styling
- **Shadcn/ui** - Beautiful UI components
- **React Router v7** - Client-side routing
- **TanStack Query** - Data fetching and caching
- **Next Themes** - Theme management

---

Built with ❤️ using modern React patterns and best practices.