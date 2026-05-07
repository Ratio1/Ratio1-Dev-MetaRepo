# Ratio1 Dev Meta-Repo Agent Notes

This repository is a GitHub template and coordination workspace for Ratio1 component development. The tracked `core-components/*` and `applications/*` entries are Git submodules, not ordinary directories.

## Boundaries

- Core public component repos are tracked as submodules under `core-components/`.
- Public application repos are tracked as submodules under `applications/`.
- Optional private components are cloned by `scripts/ratio1-meta init-private` into ignored `private-components/` as normal Git repositories. They are not tracked public submodules.
- Do not add private repositories to `.gitmodules` unless the human maintainer explicitly accepts exposing private repo names and pinned commits in the template.
- The root Apache-2.0 license applies to this meta-repo scaffold only. Check each component repository for its own license and contribution policy.

## Safe Workflow

- Before modifying a component or application, inspect root status and submodule status:
  `git status --short && git submodule status --recursive`.
- Expect initialized submodules to be on detached HEAD after `git submodule update`. Create a branch inside the component before committing component code.
- Push component commits to the component repository before committing the updated submodule pointer in this meta-repo.
- Do not claim push rights from a read check. Use `scripts/ratio1-meta rights public` or `scripts/ratio1-meta rights private`, and label results conservatively.
- Avoid destructive Git commands. Never reset or checkout away user changes unless explicitly requested.

## Useful Commands

- `./scripts/ratio1-meta doctor`
- `./scripts/ratio1-meta init-public`
- `./scripts/ratio1-meta init-private`
- `./scripts/ratio1-meta status`
- `./scripts/ratio1-meta sync-urls`
- `./scripts/ratio1-meta update-to-recorded`
- `bash tests/ratio1-meta-test.sh`
