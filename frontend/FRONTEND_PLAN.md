# Frontend Implementation Plan

## Tech Stack
- **React 19** with hooks and functional components
- **Vite** for build tooling and dev server
- **Tailwind CSS v4** with @tailwindcss/vite plugin
- **shadcn/ui** components (pre-configured)
- **React Router DOM v7** for routing
- **Tanstack React Query v5** for data fetching
- **React Hook Form + Zod** for forms and validation
- **Axios** with interceptors for API calls

## Current Architecture Overview
- Modern React 19 app with TypeScript
- Pre-configured shadcn/ui component library
- Authentication system with token refresh
- API layer with interceptors
- Responsive design with Tailwind v4
- Testing setup with Vitest

## Page-by-Page Implementation Plan

### 1. Authentication Pages
**Location**: `/auth/*`

**Components to create**:
- `src/pages/auth/LoginPage.tsx`
- `src/pages/auth/RegisterPage.tsx`
- `src/components/auth/LoginForm.tsx`
- `src/components/auth/RegisterForm.tsx`

**Features**:
- Login/Register forms with validation
- Password reset functionality
- Social login integration
- Form validation using react-hook-form + zod

**API Endpoints**:
- `POST /auth/login`
- `POST /auth/register`
- `POST /auth/refresh-tokens` (already implemented)

**Types to add**:
- `src/types/auth.ts` - Login/Register form types

### 2. Dashboard/Home Page
**Location**: `/dashboard`

**Components to create**:
- `src/pages/DashboardPage.tsx`
- `src/components/dashboard/StatsCards.tsx`
- `src/components/dashboard/RecentActivity.tsx`
- `src/components/dashboard/QuickActions.tsx`

**Features**:
- User stats overview
- Recent activity feed
- Quick action buttons
- Charts using recharts

**API Endpoints**:
- `GET /dashboard/stats`
- `GET /dashboard/activity`

**Types to add**:
- `src/types/dashboard.ts` - Stats and activity types

### 3. Profile/Settings Page
**Location**: `/profile`

**Components to create**:
- `src/pages/ProfilePage.tsx`
- `src/components/profile/ProfileForm.tsx`
- `src/components/profile/AvatarUpload.tsx`
- `src/components/profile/SecuritySettings.tsx`

**Features**:
- Profile information editing
- Avatar upload
- Password change
- Account preferences

**API Endpoints**:
- `GET /user/profile`
- `PUT /user/profile`
- `POST /user/upload-avatar`
- `PUT /user/change-password`

**Types to add**:
- `src/types/profile.ts` - Profile form and settings types

### 4. Common Layout Components

**Components to create**:
- `src/components/layout/AppLayout.tsx`
- `src/components/layout/Navbar.tsx`
- `src/components/layout/Sidebar.tsx` (uses existing shadcn sidebar)
- `src/components/layout/Footer.tsx`

**Features**:
- Responsive navigation
- User menu dropdown
- Theme toggle (dark/light)
- Mobile-friendly sidebar

### 5. Common Utilities & Hooks

**Utils to create**:
- `src/utils/validation.ts` - Zod schemas
- `src/utils/formatters.ts` - Date, currency formatters
- `src/hooks/useAuth.ts` - Authentication hook
- `src/hooks/useLocalStorage.ts` - Local storage hook

### 6. Error & Loading States

**Components to create**:
- `src/components/ui/ErrorBoundary.tsx`
- `src/components/ui/LoadingSpinner.tsx`
- `src/components/ui/EmptyState.tsx`
- `src/pages/ErrorPage.tsx`
- `src/pages/NotFoundPage.tsx`

### 7. Router Setup

**Files to modify**:
- `src/App.tsx` - Add React Router configuration
- `src/components/ProtectedRoute.tsx` - Route protection

**Routes to implement**:
- `/` - Home/Dashboard (protected)
- `/auth/login` - Login page
- `/auth/register` - Register page
- `/profile` - User profile (protected)
- `*` - 404 Not Found page

## Implementation Order

1. **Phase 1: Core Setup**
   - Router configuration
   - Layout components
   - Error boundaries

2. **Phase 2: Authentication**
   - Login/Register pages
   - Auth forms and validation
   - Protected routes

3. **Phase 3: Main Features**
   - Dashboard page
   - Profile page
   - API integrations

4. **Phase 4: Polish**
   - Error states
   - Loading states
   - Responsive design

## Notes
- All shadcn/ui components are pre-installed
- API client with auth interceptors already configured
- Tailwind v4 with CSS variables for theming
- TypeScript strict mode enabled
- Testing setup ready with Vitest