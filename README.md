# Abdul Rauf Business Access Portal

A production-ready internal web application for managing Facebook Business accounts and Pages. This application demonstrates the use of Facebook permissions: `business_management`, `pages_show_list`, and `pages_manage_metadata`.

## 🚀 Quick Start (Ready Made App)

### Prerequisites
- Node.js 18+ installed ([Download](https://nodejs.org/))
- Facebook App with required permissions

### Installation (3 Simple Steps)

1. **Install Dependencies**
   ```bash
   # Option A: Use batch file (Windows)
   Double-click: setup.bat
   
   # Option B: Manual
   npm install
   ```

2. **Configure Environment**
   - Copy `.env.local.example` to `.env.local`
   - Add your Facebook App ID and Secret
   - Generate a JWT_SECRET (32+ characters)

3. **Run App**
   ```bash
   # Option A: Use batch file (Windows)
   Double-click: start.bat
   
   # Option B: Manual
   npm run dev
   ```

4. **Open Browser**
   - Navigate to: http://localhost:3000
   - Click "Connect with Facebook"
   - Grant permissions
   - Start using the app!

**📖 Detailed Instructions:** See [QUICK_START.md](./QUICK_START.md)

---

## ✨ Features

- **Modern Dashboard UI**: Clean sidebar + topbar layout
- **Facebook OAuth**: Secure authentication flow
- **Business Management**: View and select Business accounts
- **Page Management**: Browse and manage Pages
- **App Subscription**: Subscribe app to Facebook Pages
- **Secure Storage**: Encrypted tokens in httpOnly cookies
- **Responsive Design**: Works on desktop and tablet
- **Error Handling**: Comprehensive error messages
- **Loading States**: Smooth user experience

## 🛠 Tech Stack

- **Framework**: Next.js 14+ (App Router)
- **Language**: TypeScript
- **Styling**: Tailwind CSS
- **Authentication**: Facebook OAuth 2.0
- **Token Security**: JWT encryption (jose library)
- **Hosting**: Vercel-ready

## 📁 Project Structure

```
app/
├── (dashboard)/          # Dashboard pages with shared layout
│   ├── select-business/  # Business selection
│   ├── select-page/      # Page selection
│   ├── page-settings/    # Page settings & subscription
│   └── done/             # Summary page
├── api/                   # API routes
│   ├── auth/facebook/    # OAuth endpoints
│   ├── me/businesses/    # Get user businesses
│   ├── business/[id]/    # Business pages
│   └── page/[id]/        # Page operations
├── layout.tsx            # Root layout
└── page.tsx              # Home page

components/
├── Layout.tsx            # Dashboard wrapper
├── Sidebar.tsx           # Navigation sidebar
├── Topbar.tsx            # Status bar
├── Alert.tsx             # Alert component
└── LoadingSpinner.tsx    # Loading indicator

lib/
├── facebook.ts           # Facebook Graph API helpers
└── auth.ts               # Token encryption utilities
```

## 🔐 Environment Variables

Create `.env.local` file:

```env
FB_APP_ID=your_facebook_app_id
FB_APP_SECRET=your_facebook_app_secret
FB_REDIRECT_URI=http://localhost:3000/api/auth/facebook/callback
FB_API_VERSION=v21.0
JWT_SECRET=your-strong-random-secret-key-minimum-32-characters
```

## 📱 Facebook App Configuration

1. **OAuth Redirect URI**: Add to Facebook App Settings
   - Development: `http://localhost:3000/api/auth/facebook/callback`
   - Production: `https://www.raufabdulltd.online/api/auth/facebook/callback`

2. **Required Permissions**:
   - `business_management` - Access Business accounts
   - `pages_show_list` - List Pages
   - `pages_manage_metadata` - Subscribe to Pages
   - `public_profile` - Basic profile (default)

## 🚀 Deployment (Vercel)

1. Push code to Git repository
2. Import project in Vercel
3. Add environment variables (same as `.env.local` but with production redirect URI)
4. Attach domain `raufabdulltd.online`
5. Deploy!

## 📚 API Routes

- `GET /api/auth/facebook/login` - Start OAuth flow
- `GET /api/auth/facebook/callback` - OAuth callback
- `GET /api/me/businesses` - Get user's businesses
- `GET /api/business/[id]/pages` - Get business pages
- `GET /api/page/[id]/details` - Get page details
- `GET /api/page/[id]/subscription-status` - Check subscription
- `POST /api/page/[id]/subscribe` - Subscribe app to page

## 🔒 Security Features

- **Token Encryption**: JWT-encrypted tokens
- **HTTP-Only Cookies**: Tokens never exposed to JavaScript
- **CSRF Protection**: OAuth state parameter validation
- **Secure Cookies**: Production-ready cookie flags

## 🐛 Troubleshooting

**Node.js not found**
- Install from https://nodejs.org/
- Restart computer after installation

**Port 3000 in use**
```bash
npm run dev -- -p 3001
```

**Facebook login fails**
- Verify `.env.local` has correct values
- Check Facebook App redirect URI settings
- Ensure permissions are granted

**Module not found**
```bash
npm install
```

## 📄 License

Private - Internal Business Application

---

**Made with ❤️ for Abdul Rauf Business Management**
