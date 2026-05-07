# Contributing to Ratio1 Dev MetaRepo

Contributors are welcome.

This repository coordinates work across Ratio1 component repositories. Public contributors do not need access to private Ratio1 repositories to work on public/core features.

## Contribution Paths

- For a change inside a component, open the primary pull request in that component repository.
- For a change to this meta-repo scaffold, open the pull request here.
- For a submodule pointer bump, make sure the component commit has already been pushed and reviewed in the component repository. Then update and commit only the affected gitlink in this meta-repo.

## Local Setup

```bash
./scripts/ratio1-meta doctor
./scripts/ratio1-meta init-public
./scripts/ratio1-meta status
```

Internal developers with access to private repositories can also run:

```bash
./scripts/ratio1-meta init-private
./scripts/ratio1-meta rights private
```

Private components are cloned into ignored `private-components/` as normal Git repositories. They are not part of the public submodule graph.

## Submodule Pointer Policy

- Initial public submodule pins come from each component repository's default branch when the submodule is added.
- Future pointer bumps should be reviewed through pull requests.
- Do not combine unrelated pointer bumps with broad documentation or script changes.
- Do not commit a meta-repo pointer to a component commit that has not been pushed to that component repository.

## Licensing

The root `LICENSE` covers this meta-repo scaffold. Each component repository may have its own license, notices, and contribution requirements. Check the component before redistributing or contributing code there.
