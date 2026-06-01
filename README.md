# alb-platform-trial

Day-30 platform trial — proves `commit → green CI → deployed preview` in under 30 minutes.

---

## Run locally

**Time to buildable state on a clean machine: ~10 minutes.**

### 1. Install Nix (skip if already installed)

```sh
curl --proto '=https' --tlsv1.2 -sSf \
  https://install.determinate.systems/nix | sh -s -- install
```

Then open a new terminal so `nix` is on your PATH.

> Why Nix? See [docs/adr/001-toolchain-nix-flake.md](docs/adr/001-toolchain-nix-flake.md).

### 2. Clone and enter the dev shell

```sh
git clone https://github.com/albttx/alb-platform-trial.git
cd alb-platform-trial
nix develop
```

The first run fetches tool closures from `cache.nixos.org` (~2–3 min). Subsequent runs are instant.

### 3. Install Node dependencies

```sh
npm ci
```

### 4. Verify

```sh
npm test     # should print "Tests passed"
npm run build  # compiles TypeScript to dist/
```

---

## Project structure

```
.
├── api/
│   └── health.ts         # Vercel serverless health endpoint
├── docs/
│   ├── adr/              # Architecture Decision Records
│   ├── postmortems/      # Post-incident write-ups
│   └── runbook.md        # Deployment & rollback procedures
├── public/
│   └── index.html        # Static frontend
├── src/
│   └── index.ts          # Hello world entry point
├── flake.nix             # Dev toolchain (Node 22 + core utils)
├── flake.lock            # Pinned input hashes — commit this
├── package.json
├── tsconfig.json
└── vercel.json           # Vercel deployment config
```

---

## Deploy

Preview deploys are handled by Vercel on every push to `main`. The live preview URL is recorded in the [ALB-13 close-out comment](/ALB/issues/ALB-13).

For rollback, see [docs/runbook.md](docs/runbook.md).

---

## CI

CI runs on every push to `main` and on every pull request via the shared org workflow at [`albttx/.github`](https://github.com/albttx/.github).

Jobs: lint → typecheck → test → build.

---

## Contributing

1. Branch off `main`.
2. Make changes; run `npm test` locally.
3. Open a pull request — CI runs automatically.

---

## License

[MIT](LICENSE)
