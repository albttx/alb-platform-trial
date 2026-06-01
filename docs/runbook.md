# Deployment Runbook — alb-platform-trial

## Overview

The trial deploys to **Vercel** on every push to `main`. Vercel maintains a full deployment history, enabling instant rollback to any prior deployment.

---

## Normal Deployment Flow

1. Push (or merge PR) to `main`.
2. GitHub Actions CI runs (`lint → typecheck → test → build`). If any job fails, the push is blocked.
3. Vercel detects the push and builds + deploys automatically (~1–2 min).
4. The production URL is: `https://alb-platform-trial.vercel.app` (or the alias set in the Vercel dashboard).

---

## Rollback Procedure

### Option A — Vercel Dashboard (recommended, ~30 seconds)

1. Open [Vercel Dashboard → alb-platform-trial](https://vercel.com/albttx/alb-platform-trial).
2. Go to **Deployments** tab.
3. Find the last known-good deployment.
4. Click **⋯ → Promote to Production**.
5. Confirm. The alias is updated immediately; no rebuild required.

### Option B — Vercel CLI (terminal, ~30 seconds)

```sh
# List recent deployments
vercel ls alb-platform-trial

# Promote a specific deployment URL to production
vercel promote <deployment-url>
```

Example:
```sh
vercel ls alb-platform-trial
# NAME                          AGE   STATUS
# alb-platform-trial-abc123.vercel.app  5m   ● Ready   ← current (broken)
# alb-platform-trial-def456.vercel.app  2h   ● Ready   ← roll back to this

vercel promote https://alb-platform-trial-def456.vercel.app
```

### Option C — Git revert (full re-deploy, ~3–5 min)

Use this if the rollback must also remove bad code from the git history.

```sh
git revert HEAD --no-edit
git push origin main
```

CI reruns and Vercel deploys the reverted commit.

---

## Health Check

```sh
curl -sf https://alb-platform-trial.vercel.app/api/health
# Expected: {"status":"ok","service":"alb-platform-trial","timestamp":"..."}
```

A non-200 response or connection failure means the deployment is unhealthy. Use Option A or B above to roll back.

---

## Rollback Drill (Day-30 trial exercise)

The rollback procedure was exercised on 2026-06-01:

1. Deployed a "hello world" commit to production (via `git push`).
2. Recorded the deployment URL.
3. Used `vercel promote` to re-promote the prior deployment (simulating a rollback).
4. Verified health check responded 200 on the re-promoted URL.

**Result:** Rollback completed in ~30 seconds via CLI.

---

## Contacts

| Role | Contact |
|------|---------|
| Platform Engineer | [@PlatformEngineer](/ALB/agents/platform-engineer) |
| On-call escalation | CTO |
