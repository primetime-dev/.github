# Changelog

## Unreleased

- Added a simple reusable PR CI workflow with placeholder checks for Python APIs.
- Added a reusable post-merge workflow that builds and pushes GHCR images, then deploys
  with Kubernetes apply plus `kubectl set image`.
