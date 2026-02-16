# Railway Deployment Guide for ChampQualifier

This guide will help you deploy the ChampQualifier application (Frontend, Backend, and Redis) to Railway from GitHub.

## 🚀 Quick Start

Railway will automatically detect and deploy all three services from your GitHub repository.

## 📋 Prerequisites

1. **GitHub Account** with your code pushed
2. **Railway Account** (sign up at https://railway.app)
3. **Environment Variables** ready (see below)

## 🔧 Step 1: Push Code to GitHub

Make sure your code is pushed to GitHub:

```bash
git add .
git commit -m "Ready for Railway deployment"
git push origin main
```

## 🚂 Step 2: Deploy to Railway

### Option A: Deploy via Railway Dashboard (Recommended)

1. **Login to Railway**
   - Go to https://railway.app
   - Sign in with GitHub

2. **Create New Project**
   - Click "New Project"
   - Select "Deploy from GitHub repo"
   - Choose your `template_Calling_V1` repository

3. **Railway Auto-Detection**
   Railway will automatically detect the `railway.yaml` file and create three services:
   - ✅ Redis
   - ✅ Backend
   - ✅ Frontend

### Option B: Deploy via Railway CLI

```bash
# Install Railway CLI
npm i -g @railway/cli

# Login
railway login

# Initialize project
railway init

# Link to your repo (if needed)
railway link

# Deploy
railway up
```

## 🔐 Step 3: Configure Environment Variables

Railway will need the following environment variables. Set them in the Railway dashboard for each service:

### Backend Service Environment Variables

```env
PORT=3001
NODE_ENV=production
REDIS_URL=redis://redis.railway.internal:6379
WEBHOOK_SECRET=your-webhook-secret-here
FRONTEND_URL=https://your-frontend-url.railway.app
```

### Frontend Service Environment Variables

```env
VITE_VOICE_API_URL=https://api.elevenlabs.io/v1
VITE_VOICE_API_KEY=your-elevenlabs-api-key
VITE_AGENT_ID=your-agent-id
VITE_PHONE_NUMBER_ID=your-phone-number-id
VITE_BACKEND_URL=https://your-backend-url.railway.app
VITE_WEBHOOK_URL=https://your-backend-url.railway.app/api/webhook
VITE_REDIS_URL=redis://redis.railway.internal:6379
```

### Redis Service

No environment variables needed - Railway will configure automatically.

## 📝 Step 4: Setting Environment Variables in Railway

1. **Navigate to Your Project** in Railway dashboard
2. **For Each Service** (Backend, Frontend):
   - Click on the service
   - Go to "Variables" tab
   - Click "New Variable"
   - Add each environment variable from above
   - Click "Add" or "Deploy"

### Using Railway's Internal Networking

Railway provides private networking between services. Use these special variables:

- **Redis URL**: `redis://redis.railway.internal:6379`
- **Backend Internal URL**: `http://backend.railway.internal:3001`

## 🌐 Step 5: Get Your Public URLs

After deployment, Railway assigns public URLs to services:

1. **Backend URL**: `https://your-backend-xxxxx.up.railway.app`
2. **Frontend URL**: `https://your-frontend-xxxxx.up.railway.app`

### Update Environment Variables with Public URLs

1. Update **Backend's** `FRONTEND_URL` with the frontend's public URL
2. Update **Frontend's** `VITE_BACKEND_URL` and `VITE_WEBHOOK_URL` with backend's public URL

## 🔄 Step 6: Automatic Deployments

Railway automatically deploys on every git push to your main branch.

To enable this:
1. Go to your service in Railway dashboard
2. Click "Settings"
3. Under "Deploy Triggers", ensure "Automatic Deployments" is ON
4. Set branch to `main` (or your default branch)

## 📊 Monitoring Your Services

### View Logs

```bash
# Via CLI
railway logs

# Or in Dashboard
Go to service → "Deployments" tab → Click on deployment → "View Logs"
```

### Health Checks

Railway automatically monitors:
- **Backend**: `GET /health`
- **Frontend**: `GET /`
- **Redis**: `redis-cli ping`

## 🐛 Troubleshooting

### Service Won't Start

1. **Check Logs**: Railway Dashboard → Service → Logs
2. **Verify Environment Variables**: Ensure all required vars are set
3. **Check Build Logs**: Look for errors during build phase

### Redis Connection Issues

- Ensure `REDIS_URL` uses Railway's internal domain: `redis://redis.railway.internal:6379`
- Check Redis service is running (green status)
- Verify backend has dependency on Redis in `railway.yaml`

### Frontend Can't Connect to Backend

- Check `VITE_BACKEND_URL` points to backend's public URL
- Verify backend CORS allows frontend domain
- Check backend is deployed and healthy

### Build Failures

**Backend Build Issues:**
```bash
# Check backend/package.json has correct build script
"scripts": {
  "build": "tsc",
  "start": "node dist/server.js"
}
```

**Frontend Build Issues:**
```bash
# Ensure all VITE_ environment variables are set BEFORE build
# Railway builds frontend with these variables baked in
```

## 🔒 Security Best Practices

1. **Set WEBHOOK_SECRET**: Generate a strong secret
   ```bash
   openssl rand -hex 32
   ```

2. **Use Railway Secrets**: Store sensitive values in Railway's encrypted variables

3. **Enable CORS Properly**: Update backend CORS to allow only your frontend domain

4. **Use HTTPS**: Railway provides SSL certificates automatically

## 📦 Service Architecture on Railway

```
┌─────────────────────────────────────────┐
│           Railway Project               │
├─────────────────────────────────────────┤
│                                         │
│  ┌──────────┐      ┌──────────┐       │
│  │ Frontend │◄─────┤  Redis   │       │
│  │  (Nginx) │      │  :6379   │       │
│  └────┬─────┘      └────▲─────┘       │
│       │                 │              │
│       │                 │              │
│       ▼                 │              │
│  ┌──────────┐          │              │
│  │ Backend  │──────────┘              │
│  │  :3001   │                         │
│  └──────────┘                         │
│                                         │
│  Public URLs:                          │
│  • frontend-xxx.railway.app            │
│  • backend-xxx.railway.app             │
│                                         │
│  Internal Network:                     │
│  • redis.railway.internal:6379         │
│  • backend.railway.internal:3001       │
└─────────────────────────────────────────┘
```

## 🎯 Custom Domains (Optional)

1. Go to service settings in Railway
2. Click "Networking" tab
3. Add custom domain
4. Update DNS records as instructed
5. Railway will auto-provision SSL certificate

## 💰 Railway Pricing

- **Free Tier**: $5 credit/month (enough for small projects)
- **Pro Plan**: $20/month + usage
- **Each Service** counts towards your usage

Monitor usage in Railway dashboard to avoid surprises.

## 🔄 Updating Your Deployment

Simply push to GitHub:

```bash
git add .
git commit -m "Update feature"
git push origin main
```

Railway will automatically:
1. Detect the push
2. Build new images
3. Deploy with zero-downtime
4. Rollback if health checks fail

## 📚 Additional Resources

- [Railway Documentation](https://docs.railway.app)
- [Railway CLI Reference](https://docs.railway.app/develop/cli)
- [Railway Templates](https://railway.app/templates)
- [Railway Discord](https://discord.gg/railway)

## ✅ Deployment Checklist

- [ ] Code pushed to GitHub
- [ ] Railway account created and linked to GitHub
- [ ] Project created in Railway
- [ ] All three services detected (Redis, Backend, Frontend)
- [ ] Backend environment variables set
- [ ] Frontend environment variables set
- [ ] Services deployed successfully (green status)
- [ ] Health checks passing
- [ ] Frontend accessible via public URL
- [ ] Backend API responding at `/health`
- [ ] Test a call flow end-to-end
- [ ] Webhook URL updated in ElevenLabs dashboard
- [ ] Monitoring and logging configured
- [ ] Custom domain configured (optional)

## 🎉 Success!

Once all services show green status in Railway dashboard, your application is live!

**Test your deployment:**
1. Open frontend URL
2. Enter lead information
3. Click "Call Lead"
4. Verify call initiates successfully
5. Check backend logs for webhook events

---

**Need Help?**
- Check Railway logs for detailed error messages
- Review environment variables
- Verify all services are running
- Check the troubleshooting section above
