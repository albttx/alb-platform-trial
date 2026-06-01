# ADR-001: Toolchain — Nix Flake

**Date:** 2026-06-01  
**Status:** Accepted

## Context

We need a reproducible development environment that works identically on developer machines and in CI. Options considered:

1. **Nix flake** — hash-level reproducibility, binary cache, declarative.
2. **mise/asdf** — semver pinning, no binary cache, easier onboarding.
3. **Docker devcontainer** — per-machine daemon required, slow on macOS.

## Decision

Use **Nix flake** via `flake.nix` + committed `flake.lock`.

## Rationale

- `flake.lock` pins each nixpkgs input to a full store hash, not just a semver. Two machines with the same `flake.lock` get byte-identical tool binaries from `cache.nixos.org`.
- Determinate Systems installer reduces onboarding friction to a single `curl | sh` (≈2 min).
- Binary cache means repeated `nix develop` invocations are instant after the first.

## Consequences

- Engineers who don't use NixOS still need the Nix daemon installed once.
- `flake.lock` must be committed and kept up-to-date (`nix flake update`).
- Docker devcontainer support is deferred to a future ticket if needed.
