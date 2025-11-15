# 🚀 Quick Start Guide - Ready Made Web App

## ✅ Step 1: Node.js Install Karein (Agar Nahi Hai)

1. https://nodejs.org/ se **LTS version** download karein
2. Install karein (default settings theek hain)
3. **Computer restart** karein (important!)

## ✅ Step 2: App Setup (Automatic)

**Option A: Batch File Use Karein (Easiest)**
```
Double-click: setup.bat
```

**Option B: Manual Commands**
```bash
cd E:\raufabdulltd-dashboard-app\raufabdulltd-app
npm install
```

## ✅ Step 3: Facebook App Configuration

### 3.1 Facebook Developer Console
1. https://developers.facebook.com/ pe jayein
2. Apni app select karein (ya nayi app create karein)
3. **Settings > Basic** mein:
   - **App ID** copy karein
   - **App Secret** copy karein (Show button click karein)

### 3.2 OAuth Redirect URI Add Karein
**Settings > Basic > Valid OAuth Redirect URIs** mein add karein:
```
http://localhost:3000/api/auth/facebook/callback
```

### 3.3 Permissions Request Karein
**App Review > Permissions** mein request karein:
- ✅ `business_management`
- ✅ `pages_show_list`
- ✅ `pages_manage_metadata`
- ✅ `public_profile` (default, already available)

## ✅ Step 4: Environment Variables Setup

`.env.local` file create/edit karein project folder mein:

```env
FB_APP_ID=YOUR_ACTUAL_APP_ID_HERE
FB_APP_SECRET=YOUR_ACTUAL_APP_SECRET_HERE
FB_REDIRECT_URI=http://localhost:3000/api/auth/facebook/callback
FB_API_VERSION=v21.0
JWT_SECRET=generate-a-random-32-character-string-here
```

**JWT_SECRET generate karne ke liye:**
- Online: https://randomkeygen.com/ pe jayein
- Ya koi bhi random 32+ character string use karein

## ✅ Step 5: App Run Karein

**Option A: Batch File (Easiest)**
```
Double-click: start.bat
```

**Option B: Manual Command**
```bash
npm run dev
```

## ✅ Step 6: Browser Mein Open Karein

App automatically start hoga: **http://localhost:3000**

1. Browser mein open karein
2. "Connect with Facebook" button click karein
3. Facebook login karein
4. Permissions allow karein
5. App ready hai! 🎉

---

## 📁 Project Structure

```
raufabdulltd-app/
├── app/                    # Next.js pages & API routes
│   ├── (dashboard)/        # Dashboard pages
│   ├── api/                # Backend API routes
│   └── page.tsx            # Home page
├── components/             # React components
├── lib/                    # Utility functions
├── setup.bat              # Auto setup script
├── start.bat              # Auto start script
├── .env.local            # Environment variables (create this)
└── package.json          # Dependencies
```

## 🔧 Troubleshooting

### Node.js Not Found
- Node.js install karein: https://nodejs.org/
- Computer restart karein
- Terminal restart karein

### Port 3000 Already in Use
```bash
npm run dev -- -p 3001
```
Phir browser mein: http://localhost:3001

### Facebook Login Error
- `.env.local` file check karein - sahi values hain?
- Facebook App settings mein redirect URI verify karein
- Permissions granted hain ya nahi check karein

### Module Not Found
```bash
npm install
```

## 🚀 Production Deployment (Vercel)

1. Code ko Git repository mein push karein
2. https://vercel.com pe login karein
3. New project import karein
4. Environment variables add karein (same as `.env.local` but):
   - `FB_REDIRECT_URI=https://www.raufabdulltd.online/api/auth/facebook/callback`
5. Domain `raufabdulltd.online` attach karein
6. Deploy!

---

## ✨ Features

- ✅ Modern Dashboard UI (Sidebar + Topbar)
- ✅ Facebook OAuth Integration
- ✅ Business Account Management
- ✅ Page Management
- ✅ App Subscription to Pages
- ✅ Secure Token Storage
- ✅ Responsive Design
- ✅ Error Handling
- ✅ Loading States

**App ab ready hai! Bas Node.js install karein aur setup.bat run karein!** 🎯

