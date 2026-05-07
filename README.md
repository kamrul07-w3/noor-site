# Noor Barbers - k3s Deployment

## Overview
Noor Barbers is a static website for a Muslim barbershop in Whitechapel, London.

## Files
- `index.html` - Main website (827 lines)
- `bg.mp4` - Background video (4.3MB)
- `Dockerfile` - Docker build file
- `deployment.yaml` - k3s Kubernetes manifest

## Deployment
The site is already deployed on k3s:
- **Domain:** noor.devtek.uk
- **Pod:** Runs on k3s-worker-1 (can run on any node)
- **Image:** `noor:full` (loaded on all k3s nodes)
- **Ingress:** noor.devtek.uk → nginx-ingress → noor service

## Rebuild
```bash
cd /opt/k3s-manifests/noor
docker build -t noor:full .
# Then push to k3s nodes or use a registry
```

## Infrastructure Notes
- Caddy on kvm-00 proxies noor.devtek.uk → 10.0.0.100:80 (k3s ingress)
- Image is imported locally to k3s nodes via `ctr` (no public registry)
