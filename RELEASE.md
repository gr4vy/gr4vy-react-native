# Releasing @gr4vy/embed-react-native

A release publishes `@gr4vy/embed-react-native` to npm, tags the commit
`v<version>`, and publishes a GitHub release with the version's
`CHANGELOG.md` section as its notes and the merged PRs folded below.

1. Bump the version on a branch:

   ```sh
   npm version 2.7.0 --no-git-tag-version
   ```

   The podspec reads its version from `package.json`.

   Then add a `## 2.7.0 - <date>` section at the top of `CHANGELOG.md`, with
   entries under `Breaking changes`, `Added`, `Changed` or `Fixed`. The
   release stops without them, and they become the release notes.

2. Open a pull request and merge it when CI passes.

3. CI on `main` starts the `Release` workflow. It checks the version and the
   changelog, waits for approval in the `release-manual` environment, and posts a request in
   #sdk-updates.

4. Approve the run. The workflow publishes to npm with trusted publishing (no
   npm token), then the gr4vy-sdk-release App tags the commit and publishes
   the GitHub release. The result goes to #sdk-updates.

A merge that doesn't change the version doesn't release.

If a release fails, run the `Release` workflow on `main` from the Actions tab
(or merge the fix to `main`, which starts it too). Don't re-run the failed run:
a re-run uses the workflow file of the old run. When the version is already on
npm but has no tag, the new run skips the publish and tags the commit npm
built (its `gitHead`), then publishes the GitHub release.

Only the gr4vy-sdk-release App can create tags. A tag ruleset enforces this.
The App needs **Contents** and **Workflows** read and write: GitHub refuses a
new tag whose workflow files differ from `main`'s without the second, which
happens when a workflow change merges while a release waits for approval.
