# Ratio1 Dev MetaRepo

Ratio1 Dev MetaRepo is a GitHub template repository for working across multiple Ratio1 component repositories from one checkout.

It is meant for:

- internal Ratio1 developers who need fast multi-repo coordination;
- external contributors who want to work on public/core components without private repository access;
- coding agents that need stable local instructions for submodule setup, rights checks, and pointer updates.

## Repository Shape

Public core components are tracked as Git submodules under `core-components/`. Public applications are tracked as Git submodules under `applications/`.

| Path | Repository | Visibility | Branch hint |
| --- | --- | --- | --- |
| `core-components/ratio1_sdk` | `https://github.com/Ratio1/ratio1_sdk.git` | Public core | `main` |
| `core-components/edge_node` | `https://github.com/Ratio1/edge_node.git` | Public core | `develop` |
| `core-components/naeural_core` | `https://github.com/Ratio1/naeural_core.git` | Public core | `main` |
| `core-components/edge-sdk-ts` | `https://github.com/Ratio1/edge-sdk-ts.git` | Public core | `main` |
| `applications/ratio1-explorer` | `https://github.com/Ratio1/ratio1-explorer.git` | Public application | `main` |
| `applications/services-monitor` | `https://github.com/Ratio1/services-monitor.git` | Public application | `main` |

Private Ratio1 components are not tracked in `.gitmodules`. Internal developers can clone them into ignored `private-components/` with the helper script.

## Quick Start

Create a repository from this template, clone it, then run:

```bash
./scripts/ratio1-meta doctor
./scripts/ratio1-meta init-public
./scripts/ratio1-meta status
```

The public path works without private repository access.

Internal developers can also run:

```bash
./scripts/ratio1-meta rights private
./scripts/ratio1-meta init-private
```

Private components are cloned as normal Git repositories under `private-components/`. They are intentionally ignored and do not affect public template submodule initialization.

## Helper Commands

```bash
./scripts/ratio1-meta help
```

Common commands:

- `doctor`: checks local Git, repo shape, `.gitmodules`, and optional GitHub CLI availability.
- `init-public`: initializes only tracked public submodules.
- `init-private`: clones optional private repositories into ignored `private-components/`.
- `init-all`: runs public and private initialization.
- `status`: reports root status, public submodule status, and optional private component status.
- `sync-urls`: runs `git submodule sync` for public submodule URLs only.
- `update-to-recorded`: checks out public submodules to the exact commits recorded by this meta-repo.
- `rights public|private|all`: checks read access conservatively.

`rights` does not prove push access. Without `gh`, it uses `git ls-remote` read probes. With `gh`, `viewerPermission` describes the authenticated GitHub API identity, which may differ from the identity used by Git over SSH or HTTPS.

## Working in a Submodule

After `git submodule update --init --recursive`, a submodule is usually checked out at a detached commit. Create a branch inside the component before committing:

```bash
cd core-components/ratio1_sdk
git switch -c my-change
# edit, test, commit
git push -u origin my-change
```

Then update the meta-repo pointer from the root:

```bash
cd ../..
git status --short
git add core-components/ratio1_sdk
git commit -m "chore: bump ratio1_sdk"
```

Push component commits before committing the updated gitlink in this meta-repo. Future pointer bumps should be reviewed through pull requests.

## Authentication Notes

Public submodules use HTTPS clone URLs so external users can read them without SSH setup. Developers with write access can configure push URLs inside a component:

```bash
cd core-components/ratio1_sdk
git remote set-url --push origin git@github.com:Ratio1/ratio1_sdk.git
```

Or use a Git URL rewrite if that matches your local credential setup:

```bash
git config --global url."git@github.com:Ratio1/".insteadOf https://github.com/Ratio1/
```

If private setup fails, check SSH credentials and repository membership:

```bash
ssh -T git@github.com
./scripts/ratio1-meta rights private
```

## Governance

- The meta-repo records exact component commits through submodule gitlinks.
- `.gitmodules` includes branch hints only for explicit remote-update workflows.
- `init-public` and `update-to-recorded` do not bump submodule pointers.
- Do not add private repositories as public template submodules unless maintainers explicitly accept exposing private repo names and pinned commit IDs.
- The root `LICENSE` covers this meta-repo scaffold. Each component repository may have its own license and contribution rules.

## Agent Guidance

Agents should read `AGENTS.md` before making changes. The key rules are:

- treat `core-components/*` and `applications/*` as submodules;
- keep private components out of public `.gitmodules`;
- never infer push rights from read checks;
- preserve user changes in the root repo and inside initialized components.

## Troubleshooting

Refresh submodule URLs after `.gitmodules` changes:

```bash
./scripts/ratio1-meta sync-urls
```

Return public submodules to the recorded commits:

```bash
./scripts/ratio1-meta update-to-recorded
```

Inspect the recorded gitlinks:

```bash
git ls-files -s core-components applications
```

Valid submodule entries use mode `160000`.

## References

- Git submodules: <https://git-scm.com/docs/git-submodule>
- `.gitmodules` format: <https://git-scm.com/docs/gitmodules>
- GitHub template repositories: <https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-template-repository>
- OpenAI Codex `AGENTS.md`: <https://developers.openai.com/codex/guides/agents-md>
- AGENTS.md convention: <https://agents.md/>
