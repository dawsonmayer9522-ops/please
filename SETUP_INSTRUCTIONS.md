# App Chalane Ke Liye Instructions (Urdu/Hindi)

## Step 1: Node.js Install Karein

1. https://nodejs.org/ se Node.js download karein (LTS version recommended)
2. Install karein
3. Terminal/Command Prompt restart karein
4. Verify karein:
   ```bash
   node --version
   npm --version
   ```

## Step 2: Dependencies Install Karein

Project folder mein jayein aur dependencies install karein:

```bash
cd E:\raufabdulltd-dashboard-app\raufabdulltd-app
npm install
```

## Step 3: Environment Variables Setup

`.env.local` file create karein project root mein:

```env
FB_APP_ID=YOUR_FACEBOOK_APP_ID
FB_APP_SECRET=YOUR_FACEBOOK_APP_SECRET
FB_REDIRECT_URI=http://localhost:3000/api/auth/facebook/callback
FB_API_VERSION=v21.0
JWT_SECRET=your-strong-random-secret-key-minimum-32-characters
```

**Important:**
- `FB_APP_ID` aur `FB_APP_SECRET` Facebook Developer Console se lein
- `JWT_SECRET` ke liye ek strong random string use karein

## Step 4: Facebook App Configure Karein

1. https://developers.facebook.com/ mein login karein
2. Apni app select karein
3. **Settings > Basic** mein:
   - **Valid OAuth Redirect URIs** add karein:
     - `http://localhost:3000/api/auth/facebook/callback` (local development)
     - `https://www.raufabdulltd.online/api/auth/facebook/callback` (production)
4. **App Review > Permissions** mein request karein:
   - `business_management`
   - `pages_show_list`
   - `pages_manage_metadata`
   - `public_profile` (default)

## Step 5: App Run Karein

Development server start karein:

```bash
npm run dev
```

App ab available hoga: **http://localhost:3000**

Browser mein open karein aur Facebook se connect karein!

## Production Deployment (Vercel)

1. Code ko Git repository mein push karein
2. Vercel.com pe login karein
3. New project import karein
4. Environment variables add karein (same as `.env.local` but with production redirect URI)
5. Domain `raufabdulltd.online` attach karein
6. Deploy!

## Troubleshooting

**Error: npm not found**
- Node.js install karein
- Terminal restart karein

**Error: Module not found**
- `npm install` dobara run karein

**Facebook Login Error**
- Check karein `.env.local` file sahi hai
- Facebook App settings mein redirect URI verify karein
- Permissions granted hain ya nahi check karein

**Port already in use**
- Port 3000 already use ho raha hai to:
  ```bash
  npm run dev -- -p 3001
  ```

