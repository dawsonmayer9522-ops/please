# Environment Variables Setup

`.env.local` file create karein project root mein (`E:\raufabdulltd-dashboard-app\raufabdulltd-app\.env.local`)

## Required Variables:

```env
FB_APP_ID=YOUR_FACEBOOK_APP_ID
FB_APP_SECRET=YOUR_FACEBOOK_APP_SECRET
FB_REDIRECT_URI=http://localhost:3000/api/auth/facebook/callback
FB_API_VERSION=v21.0
JWT_SECRET=your-strong-random-secret-key-minimum-32-characters-long
```

## Instructions:

1. Facebook App ID aur Secret aapke Facebook Developer Console se lein
2. Local development ke liye `FB_REDIRECT_URI` ko `http://localhost:3000/api/auth/facebook/callback` rakhein
3. Production ke liye `https://www.raufabdulltd.online/api/auth/facebook/callback` use karein
4. `JWT_SECRET` ke liye ek strong random string generate karein (minimum 32 characters)

## Facebook App Configuration:

1. Facebook Developer Console mein jayein: https://developers.facebook.com/
2. Apni app select karein
3. Settings > Basic mein:
   - Valid OAuth Redirect URIs add karein:
     - `http://localhost:3000/api/auth/facebook/callback` (local dev)
     - `https://www.raufabdulltd.online/api/auth/facebook/callback` (production)
4. Permissions request karein:
   - `business_management`
   - `pages_show_list`
   - `pages_manage_metadata`
   - `public_profile`

