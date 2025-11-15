# Node.js Install Karne Ke Liye (Chocolatey Se)

## Chocolatey Installation Complete Hone Ke Baad

Jab Chocolatey install ho jaye, phir yeh command run karein:

### Step 1: Node.js Install (Chocolatey Se)
```powershell
choco install nodejs-lts -y
```

Ya agar direct installer se install karna hai:
1. https://nodejs.org/ se download karein
2. Installer run karein
3. Default settings theek hain

### Step 2: Terminal Restart
**Important:** Installation ke baad terminal/command prompt ko **completely close** karein aur **naya terminal open** karein.

### Step 3: Verify Installation
Naye terminal mein:
```bash
node --version
npm --version
```

Agar version numbers dikhaye, to Node.js sahi se install hai! ✅

### Step 4: App Setup
```bash
cd E:\raufabdulltd-dashboard-app\raufabdulltd-app
npm install
```

### Step 5: App Start
```bash
npm run dev
```

---

## Alternative: Direct Installer

Agar Chocolatey se problem aaye, to:
1. https://nodejs.org/ se **LTS version** download karein
2. Installer run karein
3. "Add to PATH" option check karein (default mein hota hai)
4. Install complete hone ke baad terminal restart karein

---

**Chocolatey installation complete hone ka wait karein, phir Node.js install karein!** 🚀

