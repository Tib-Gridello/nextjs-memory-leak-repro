# Next.js 16.1.6 Memory Leak Reproduction

ArrayBuffer memory leak in Next.js 16.1.6 with `output: 'standalone'`. Requests to pages or API routes that use `fetch` cause `arrayBuffers` to grow linearly until OOM. GC never reclaims them.

**Fixed in `next@16.2.0-canary.79`**, not yet in any stable release.

## Reproduce

```bash
docker build -t nextjs-leak .
docker run -p 3000:3000 --memory=4g nextjs-leak
```

Send traffic (second terminal):

```bash
bash scripts/load.sh http://localhost:3000 120
```

Monitor memory (third terminal):

```bash
bash scripts/monitor.sh http://localhost:3000
```

`arrayBuffers` grows ~5 MB/s and never reclaims. With `next@canary`, it returns to baseline after load stops.

## Root cause

1. `clone-response.ts` — only `cloned1` registered with `FinalizationRegistry`, not `cloned2`. Fixed in [#88577](https://github.com/vercel/next.js/pull/88577).
2. `lru-cache.ts` — zero-size entries bypass eviction. Fixed in [#89040](https://github.com/vercel/next.js/pull/89040).

Both fixes are in canary but not in 16.x stable.
