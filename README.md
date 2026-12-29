<p align="center">
  <img src=".github/assets/banner.png" alt="Zagaday · .github: the public profile and shared community files. A Kogut Studios game." width="100%">
</p>

# .github

**The public profile of the Zagaday organisation and the community files shared by all of its repositories.**

Zagaday is a Kogut Studios game.

| Path | What it is |
|---|---|
| `profile/README.md` | The organisation profile shown to everyone |
| `profile/assets/` | The banner shown in the profile, copied from the brand files in the `docs` repository |
| `.github/ISSUE_TEMPLATE/` | The issue forms every repository uses unless it brings its own: epic, task, bug, research, decision |
| `.github/PULL_REQUEST_TEMPLATE.md` | The pull request template with the Definition of Done checklist |
| `CONTRIBUTING.md` | How work reaches `main` |
| `SECURITY.md` | How to report a vulnerability |
| `LICENSE` | All rights reserved |
| `scripts/install-hooks.sh` | Run once per clone: it switches on the pre-push hook, which runs `scripts/check.sh` before every push |
| `scripts/check.sh` | The checks to run before a push; CI runs the same script |

This repository is public. It holds no product details beyond what the profile says, no secrets and no contact data.

A repository that needs a form of its own adds it under its own `.github/ISSUE_TEMPLATE/`; that repository then shows only its own forms, so it copies the shared ones it still wants.

The profile that members see, and the organisation's GitHub settings, are in the private `.github-private` repository.

---

© 2026 Andrii Kohut. All rights reserved. Zagaday is a Kogut Studios game. See [LICENSE](LICENSE).
