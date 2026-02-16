# 🚂 Railway Deployment - Quick Start

Deploy ChampQualifier to Railway with automatic GitHub integration in 5 minutes!

## 🎯 What Gets Deployed

Railway will automatically detect and deploy **3 services** from this repository:

1. **Redis** - Data storage (automatically configured)
2. **Backend** - Express API server (port 3001)
3. **Frontend** - React + Vite app (Nginx)

## 🚀 Deploy Now (3 Steps)

### Step 1: Push to GitHub

```bash
git add .
git commit -m "Deploy to Railway"
git push origin main
```

### Step 2: Deploy on Railway

1. Go to [railway.app/new](https://railway.app/new)
2. Click **"Deploy from GitHub repo"**
3. Select this repository
4. Railway auto-detects `railway.yaml` and creates 3 services ✨

### Step 3: Set Environment Variables

**Backend Service:**
- Go to Backend service → Variables tab
- Add these variables:

```env
PORT=3001
NODE_ENV=production
REDIS_URL=redis://redis.railway.internal:6379
WEBHOOK_SECRET=<generate-with-openssl-rand-hex-32>
FRONTEND_URL=<will-get-after-deploy>
```

**Frontend Service:**
- Go to Frontend service → Variables tab
- Add these variables:

```env
VITE_VOICE_API_URL=https://api.elevenlabs.io/v1
VITE_VOICE_API_KEY=<your-elevenlabs-key>
VITE_AGENT_ID=<your-agent-id>
VITE_PHONE_NUMBER_ID=<your-phone-id>
VITE_BACKEND_URL=<will-get-after-deploy>
VITE_WEBHOOK_URL=<backend-url>/api/webhook
```

**Redis Service:**
- No configuration needed! 🎉

### Step 4: Update URLs

After first deployment, Railway gives you public URLs:

```
Frontend: https://champqualifier-xxxxx.up.railway.app
Backend:  https://champqualifier-backend-xxxxx.up.railway.app
```

**Update these variables:**

1. Backend's `FRONTEND_URL` → Use frontend URL
2. Frontend's `VITE_BACKEND_URL` → Use backend URL
3. Frontend's `VITE_WEBHOOK_URL` → `<backend-url>/api/webhook`

Click **"Deploy"** to apply changes.

## ✅ Verify Deployment

1. **Check Service Status**: All 3 services should be green ✅
2. **Test Backend**: `curl https://your-backend-url.railway.app/health`
3. **Test Frontend**: Open frontend URL in browser
4. **Test Call Flow**: Try initiating a call

## 🔄 Auto-Deploy on Push

Railway automatically deploys when you push to GitHub:

```bash
git add .
git commit -m "Update feature"
git push origin main
# Railway deploys automatically! 🚀
```

## 🔧 Alternative: Deploy with Railway CLI

```bash
# Install CLI
npm install -g @railway/cli

# Login
railway login

# Initialize
railway init

# Deploy
railway up
```

## 📊 Monitor Your App

**View Logs:**
- Dashboard → Service → "View Logs"
- Or: `railway logs -s backend`

**Check Metrics:**
- Dashboard shows CPU, Memory, Network usage

## 🐛 Common Issues

### "Redis connection error"
- ✅ Solution: Ensure `REDIS_URL=redis://redis.railway.internal:6379`

### "CORS error"
- ✅ Solution: Update backend's `FRONTEND_URL` to your frontend domain

### "Frontend shows blank"
- ✅ Solution: Rebuild frontend with correct `VITE_BACKEND_URL`

### "Build failed"
- ✅ Solution: Check logs for missing dependencies or env vars

## 📁 Files Added for Railway

```
.
├── railway.yaml              # Multi-service configuration
├── railway.json              # Build settings
├── railway.toml              # Frontend deploy config
├── backend/railway.toml      # Backend deploy config
├── nixpacks.toml             # Nixpacks build config
├── .railwayignore            # Files to exclude
├── .env.railway              # Environment variables template
├── RAILWAY_DEPLOYMENT.md     # Detailed guide
└── deploy-railway.sh         # Helper script
```

## 💰 Pricing

- **Free Tier**: $5 credit/month
- **Each service** uses resources
- **Estimate**: ~$3-5/month for this app

Monitor: Dashboard → Usage

## 🎓 Learn More

- 📖 [Full Deployment Guide](RAILWAY_DEPLOYMENT.md) - Comprehensive instructions
- 🌐 [Railway Docs](https://docs.railway.app)
- 💬 [Railway Discord](https://discord.gg/railway)

## 🎉 You're Done!

Your app is now:
- ✅ Deployed on Railway
- ✅ Auto-deploying on git push
- ✅ Scaled with Redis
- ✅ SSL enabled (HTTPS)
- ✅ Monitored with health checks

**Test your live app and start calling leads!** 📞

---

**Need help?** Check `RAILWAY_DEPLOYMENT.md` for detailed troubleshooting.
