# 🚀 App Start Karne Ke Liye

## ⚠️ Important: Terminal Restart Karein

Aapne Node.js install kiya hai, lekin terminal abhi use nahi kar pa raha. 

### Solution 1: Terminal Restart (Recommended)
1. **Current terminal/command prompt ko completely close karein**
2. **Naya terminal/command prompt open karein**
3. Phir yeh command run karein:

```bash
cd E:\raufabdulltd-dashboard-app\raufabdulltd-app
npm install
npm run dev
```

### Solution 2: Batch File Use Karein
1. **File Explorer mein jayein**: `E:\raufabdulltd-dashboard-app\raufabdulltd-app`
2. **Double-click karein**: `refresh-and-start.bat`
3. Agar phir bhi error aaye, to terminal restart karein

### Solution 3: Manual PATH Add Karein
1. Node.js installation folder find karein (usually `C:\Program Files\nodejs`)
2. System Environment Variables mein add karein
3. Terminal restart karein

---

## ✅ After Terminal Restart

Jab terminal restart ho jaye, phir yeh steps follow karein:

### Step 1: Dependencies Install
```bash
cd E:\raufabdulltd-dashboard-app\raufabdulltd-app
npm install
```

### Step 2: Environment Variables Setup
`.env.local` file create karein (agar nahi hai):
```env
FB_APP_ID=YOUR_FACEBOOK_APP_ID
FB_APP_SECRET=YOUR_FACEBOOK_APP_SECRET
FB_REDIRECT_URI=http://localhost:3000/api/auth/facebook/callback
FB_API_VERSION=v21.0
JWT_SECRET=any-random-32-character-string-here
```

### Step 3: App Start
```bash
npm run dev
```

### Step 4: Browser Mein Open
http://localhost:3000

---

## 🔍 Verify Node.js Installation

Naye terminal mein yeh command run karein:
```bash
node --version
npm --version
```

Agar version numbers dikhaye, to Node.js sahi se install hai! ✅

---

**Terminal restart karein aur phir try karein!** 🚀

