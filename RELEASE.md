# Releasing @gr4vy/embed-react-native

A release publishes `@gr4vy/embed-react-native` to npm, tags the commit
`v<version>`, and publishes a GitHub release with generated notes.

1. Bump the version on a branch:

   ```sh
   npm version 2.7.0 --no-git-tag-version
   ```

   The podspec reads its version from `package.json`.

2. Open a pull request and merge it when CI passes.

3. CI on `main` starts the `Release` workflow. It checks the version, waits for
   approval in the `release-manual` environment, and posts a request in
   #sdk-updates.

4. Approve the run. The workflow publishes to npm with trusted publishing (no
   npm token), then the gr4vy-sdk-release App tags the commit and publishes
   the GitHub release. The result goes to #sdk-updates.

A merge that doesn't change the version doesn't release.

If a release fails, open its run and click **Re-run failed jobs**. The publish
step is skipped when the version is already on npm, so a re-run finishes the
tag and the GitHub release. If the release failed before it published, you can
also run the `Release` workflow on `main` from the Actions tab.

Only the gr4vy-sdk-release App can create tags. A tag ruleset enforces this.
