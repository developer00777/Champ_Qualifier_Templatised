# 🏗️ Railway Architecture Diagram

## System Architecture on Railway

```
┌───────────────────────────────────────────────────────────────────┐
│                         RAILWAY PLATFORM                          │
│                                                                   │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │                    Your GitHub Repository                   │  │
│  │                                                             │  │
│  │  • Pushes trigger automatic deployments                    │  │
│  │  • Railway watches main branch                             │  │
│  │  • Reads railway.yaml for service definitions              │  │
│  └───────────────────┬────────────────────────────────────────┘  │
│                      │                                            │
│                      │ Auto-Deploy                                │
│                      ▼                                            │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │              RAILWAY PROJECT: ChampQualifier               │  │
│  │                                                             │  │
│  │  ┌──────────────────────────────────────────────────────┐  │  │
│  │  │  Service 1: Redis                                    │  │  │
│  │  │  ─────────────────                                   │  │  │
│  │  │  Image: redis:7-alpine                               │  │  │
│  │  │  Internal: redis.railway.internal:6379               │  │  │
│  │  │  Storage: Persistent volume (/data)                  │  │  │
│  │  │  Health: redis-cli ping                              │  │  │
│  │  │  Status: 🟢 Healthy                                   │  │  │
│  │  └───────────────────┬──────────────────────────────────┘  │  │
│  │                      │                                      │  │
│  │                      │ Internal Network                     │  │
│  │                      │ (Private DNS)                        │  │
│  │                      │                                      │  │
│  │  ┌───────────────────▼──────────────────────────────────┐  │  │
│  │  │  Service 2: Backend API                              │  │  │
│  │  │  ────────────────────                                │  │  │
│  │  │  Build: Dockerfile.backend                           │  │  │
│  │  │  Language: Node.js 20 (TypeScript)                   │  │  │
│  │  │  Internal: backend.railway.internal:3001             │  │  │
│  │  │  Public: backend-xxx.up.railway.app                  │  │  │
│  │  │  Health: GET /health                                 │  │  │
│  │  │  Dependencies: Redis                                 │  │  │
│  │  │  Status: 🟢 Healthy                                   │  │  │
│  │  │                                                       │  │  │
│  │  │  Environment:                                        │  │  │
│  │  │  • REDIS_URL → redis.railway.internal:6379          │  │  │
│  │  │  • PORT=3001                                         │  │  │
│  │  │  • NODE_ENV=production                               │  │  │
│  │  │  • FRONTEND_URL → frontend public URL                │  │  │
│  │  └───────────────────┬──────────────────────────────────┘  │  │
│  │                      │                                      │  │
│  │                      │ Internal Network                     │  │
│  │                      │ (Service Mesh)                       │  │
│  │                      │                                      │  │
│  │  ┌───────────────────▼──────────────────────────────────┐  │  │
│  │  │  Service 3: Frontend (React + Vite)                  │  │  │
│  │  │  ─────────────────────────────────                   │  │  │
│  │  │  Build: Dockerfile.frontend                          │  │  │
│  │  │  Server: Nginx                                       │  │  │
│  │  │  Public: frontend-xxx.up.railway.app                 │  │  │
│  │  │  Health: GET /                                       │  │  │
│  │  │  Dependencies: Backend                               │  │  │
│  │  │  Status: 🟢 Healthy                                   │  │  │
│  │  │                                                       │  │  │
│  │  │  Build-time Environment:                             │  │  │
│  │  │  • VITE_BACKEND_URL → backend public URL             │  │  │
│  │  │  • VITE_VOICE_API_KEY → ElevenLabs key               │  │  │
│  │  │  • VITE_AGENT_ID → ElevenLabs agent                  │  │  │
│  │  └──────────────────────────────────────────────────────┘  │  │
│  │                                                             │  │
│  └─────────────────────────────────────────────────────────────┘  │
│                                                                   │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │              Railway Platform Features                     │  │
│  │  ─────────────────────────────────────                    │  │
│  │  • Auto SSL/TLS (HTTPS)                                   │  │
│  │  • Load Balancing                                         │  │
│  │  • Health Monitoring                                      │  │
│  │  • Automatic Rollbacks                                    │  │
│  │  • Zero-Downtime Deploys                                  │  │
│  │  • Metrics & Logging                                      │  │
│  │  • Private Networking                                     │  │
│  └────────────────────────────────────────────────────────────┘  │
└───────────────────────────────────────────────────────────────────┘
         │                      │                      │
         │                      │                      │
         ▼                      ▼                      ▼
    ┌────────┐          ┌──────────┐          ┌──────────────┐
    │ Users  │          │ Webhooks │          │ ElevenLabs   │
    │ (Web)  │◄────────►│ from     │◄────────►│ Voice API    │
    └────────┘          │ Eleven   │          └──────────────┘
                        └──────────┘
```

## Deployment Flow

```
┌─────────────────────────────────────────────────────────────────┐
│                     DEPLOYMENT PIPELINE                         │
└─────────────────────────────────────────────────────────────────┘

Step 1: Developer Pushes Code
──────────────────────────────
    ┌──────────┐
    │  Local   │
    │  Machine │
    └─────┬────┘
          │ git push origin main
          ▼
    ┌──────────┐
    │  GitHub  │
    └─────┬────┘
          │ Webhook trigger
          ▼

Step 2: Railway Detects Change
───────────────────────────────
    ┌────────────────┐
    │ Railway        │
    │ Webhook        │
    │ Listener       │
    └───────┬────────┘
            │ Reads railway.yaml
            ▼

Step 3: Build Services
──────────────────────
    ┌────────────────┐
    │ Build Queue    │
    └───────┬────────┘
            │
            ├─► Redis:    Pull image ✓
            │
            ├─► Backend:  Build Dockerfile.backend
            │             ├─ Install dependencies
            │             ├─ Compile TypeScript
            │             └─ Create production image ✓
            │
            └─► Frontend: Build Dockerfile.frontend
                          ├─ Install dependencies
                          ├─ Build Vite app
                          ├─ Create Nginx image
                          └─ Production ready ✓

Step 4: Health Checks
──────────────────────
    ┌────────────────┐
    │ Health Check   │
    │ System         │
    └───────┬────────┘
            │
            ├─► Redis:    redis-cli ping → PONG ✓
            │
            ├─► Backend:  GET /health → 200 OK ✓
            │
            └─► Frontend: GET / → 200 OK ✓

Step 5: Deploy (Zero Downtime)
───────────────────────────────
    ┌────────────────┐
    │ Old Version    │  ◄─── Still serving traffic
    └────────────────┘
            │
            │ Traffic gradually shifts
            ▼
    ┌────────────────┐
    │ New Version    │  ◄─── Now serving traffic
    └───────┬────────┘
            │
            └─► Old version terminated ✓

Step 6: Monitor
───────────────
    ┌────────────────┐
    │ Monitoring     │
    │ Dashboard      │
    └───────┬────────┘
            │
            ├─► Metrics: CPU, Memory, Network
            ├─► Logs: Real-time streaming
            ├─► Alerts: If health checks fail
            └─► Auto-Rollback: If errors detected

🎉 DEPLOYMENT COMPLETE!
```

## Network Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                    NETWORK TOPOLOGY                             │
└─────────────────────────────────────────────────────────────────┘

External Traffic (Internet)
         │
         │ HTTPS (443)
         ▼
┌─────────────────┐
│  Railway CDN    │
│  Load Balancer  │
│  & SSL Proxy    │
└────────┬────────┘
         │
         ├────────────────────┬───────────────────┐
         │                    │                   │
         ▼                    ▼                   ▼
┌──────────────┐    ┌──────────────┐    ┌──────────────┐
│  Frontend    │    │  Backend     │    │  Redis       │
│  Public URL  │    │  Public URL  │    │  (Private)   │
│              │    │              │    │              │
│  Port: 80    │    │  Port: 3001  │    │  Port: 6379  │
└──────┬───────┘    └──────┬───────┘    └──────┬───────┘
       │                   │                    │
       └───────────────────┴────────────────────┘
                           │
                  Internal Network
              (Private Railway Mesh)
           railway.internal domain
```

## Service Dependencies

```
Redis (Stateful)
  │
  │ Required by
  ▼
Backend (Stateless)
  │
  │ Required by
  ▼
Frontend (Stateless)

Startup Order:
1. Redis starts first
2. Backend waits for Redis health check
3. Frontend waits for Backend to be ready
```

## Data Flow

```
User Action Flow:
─────────────────

1. User visits frontend
   Browser → Railway CDN → Frontend (Nginx)

2. User clicks "Call Lead"
   Frontend → Backend API → Redis (store lead data)

3. Backend calls ElevenLabs
   Backend → ElevenLabs API → Initiates call

4. Call in progress
   ElevenLabs → User's Phone (Voice call)

5. Webhook callback
   ElevenLabs → Backend /api/webhook → Redis (store transcript)

6. Frontend polls for updates
   Frontend → Backend → Redis → Return transcript

7. User sees live transcript
   Frontend updates UI in real-time
```

## Storage Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                      DATA STORAGE                               │
└─────────────────────────────────────────────────────────────────┘

Redis (In-Memory + Persistent)
├─ Volume: /data (persistent across restarts)
├─ AOF enabled (Append-Only File)
└─ Data Types Stored:
    │
    ├─ transcript:{leadId}
    │  └─ JSON: {leadId, conversationId, messages[]}
    │
    ├─ lead:status:{leadId}
    │  └─ Hash: {status, updatedAt}
    │
    ├─ lead:{leadId}
    │  └─ JSON: {name, phone, email, ...}
    │
    └─ conv:{leadId}
       └─ String: conversationId

TTL: 24 hours (86400 seconds)
```

## Scaling Strategy

```
Current Setup (Single Instances):
──────────────────────────────────
Redis:    1 instance (stateful)
Backend:  1 instance
Frontend: 1 instance

Future Scaling (Horizontal):
────────────────────────────
Redis:    1 instance (use Redis Cluster for HA)
Backend:  N instances (Railway auto-scales)
Frontend: N instances (Railway auto-scales)

Load Distribution:
──────────────────
Railway automatically load balances across instances
```

## Environment Configuration

```
┌────────────────────────────────────────────────────────────────┐
│              ENVIRONMENT VARIABLES FLOW                        │
└────────────────────────────────────────────────────────────────┘

GitHub Repository
  │
  │ Contains: .env.railway (template only)
  ▼
Railway Dashboard
  │
  │ Developer sets: Variables per service
  ▼
Build Time (Frontend)
  │
  │ VITE_ variables baked into bundle
  ▼
Runtime (Backend)
  │
  │ Environment variables loaded from Railway
  ▼
Application
  │
  │ Code accesses via process.env
  ▼
Secure execution with proper configuration
```

## Security Architecture

```
┌────────────────────────────────────────────────────────────────┐
│                    SECURITY LAYERS                             │
└────────────────────────────────────────────────────────────────┘

Layer 1: Network Security
─────────────────────────
• Railway private network (*.railway.internal)
• Redis only accessible internally
• No public Redis exposure

Layer 2: Transport Security
────────────────────────────
• Automatic SSL/TLS (Let's Encrypt)
• HTTPS enforced on public URLs
• Certificate auto-renewal

Layer 3: Application Security
──────────────────────────────
• CORS configured (origin whitelisting)
• Helmet.js security headers
• Webhook signature verification
• Rate limiting (add if needed)

Layer 4: Data Security
──────────────────────
• Environment variables encrypted at rest
• Redis data encrypted in transit
• Secrets never committed to git

Layer 5: Access Control
───────────────────────
• Railway role-based access
• GitHub repository permissions
• API key authentication (ElevenLabs)
```

## Monitoring & Observability

```
┌────────────────────────────────────────────────────────────────┐
│                    OBSERVABILITY STACK                         │
└────────────────────────────────────────────────────────────────┘

Metrics (Automatic)
───────────────────
• CPU usage per service
• Memory consumption
• Network I/O
• Request rate
• Response times
• Error rates

Logs (Streaming)
────────────────
• Application logs (console.log)
• Access logs (morgan)
• Error logs (console.error)
• Build logs
• Deployment logs

Health Checks
─────────────
• Redis: redis-cli ping (every 10s)
• Backend: GET /health (every 10s)
• Frontend: GET / (every 10s)

Alerts
──────
• Service down
• Health check failure
• High error rate
• Memory/CPU threshold
• Deployment failure
```

## Cost Optimization

```
┌────────────────────────────────────────────────────────────────┐
│                    RESOURCE ALLOCATION                         │
└────────────────────────────────────────────────────────────────┘

Service      Memory    CPU     Cost/Month (estimate)
─────────────────────────────────────────────────────
Redis        512 MB    0.5     ~$1-2
Backend      1 GB      1.0     ~$2-3
Frontend     512 MB    0.5     ~$1-2
─────────────────────────────────────────────────────
Total                          ~$4-7/month

Free Tier: $5/month credit (covers this app!)

Optimization Tips:
• Use Railway's internal network (free)
• Share Redis across environments
• Scale only when needed
• Monitor usage dashboard
```

---

## 🎓 Understanding This Architecture

**Key Concepts:**

1. **Multi-Service Deploy**: One git push deploys all 3 services
2. **Internal Networking**: Services talk via private network
3. **Stateless Backend/Frontend**: Can scale horizontally
4. **Stateful Redis**: Persistent storage with volumes
5. **Zero Downtime**: New versions deployed alongside old
6. **Auto Health Checks**: Automatic monitoring and rollback
7. **SSL/TLS**: Automatic HTTPS for all public URLs

**Why This Architecture?**

- ✅ **Scalable**: Each service scales independently
- ✅ **Resilient**: Health checks ensure availability
- ✅ **Secure**: Private network + SSL + secrets management
- ✅ **Fast**: CDN + load balancing
- ✅ **Simple**: One config file for everything
- ✅ **Cost-Effective**: Free tier covers this setup!

---

**Next:** Deploy and watch this architecture come alive! 🚀
