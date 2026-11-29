# Upstream synchronization

The LineageOS sync runs on Tuesdays at 00:00 UTC and the VanillaSU submodule sync runs on Mondays at 10:00 UTC. Both workflows also support manual dispatch. They create pull requests rather than changing the base branch directly.

Repository variables:

- `SYNC_BASE_BRANCH`: base branch for synchronization pull requests and releases. Defaults to the repository's default branch.
- `LINEAGEOS_UPSTREAM_BRANCH`: LineageOS branch to merge. Defaults to `lineage-24.0`.

GitHub Actions must be allowed to create pull requests in repository settings. By default the workflows use `GITHUB_TOKEN`. Events created by this token have restricted workflow triggering; pull request checks may require approval or may not run automatically. To enable normal push and pull request events, optionally provide a `SYNC_GITHUB_TOKEN` repository secret containing a GitHub App installation token or other suitably scoped token with access to repository contents and pull requests. Protect that credential and grant only the required permissions.

Only one open pull request per synchronization type is allowed. A subsequent run leaves it unchanged until it is merged or closed. Candidate branch names contain the UTC date and unique workflow run identifiers. The existing Build Kernel workflow must successfully build the candidate before a pull request is created; the branch and base are checked again after the build. Failed builds leave their candidate branches for inspection. Merge conflicts and non-fast-forward VanillaSU updates fail without creating a pull request. To protect against changes after the pre-PR check, require up-to-date branches and a successful merge-time build through branch protection or a merge queue.

After a LineageOS synchronization pull request is merged, a successful `Build Kernel` push run for the actual merge commit triggers the patch release workflow. The release uses the artifact from that exact run; it requires an existing release with a numeric `major.minor.patch` tag.
