# ci-templates

Central reusable GitHub Actions workflows for Primetime Python API repositories.

## Reusable Workflows

- `.github/workflows/python-api-ci.yml`
  - fixed Python repo contract driven by `make`
  - bootstraps the repo toolchain with `make bootstrap`
  - runs repo hooks in order:
    - `pre-lint`, `lint`, `post-lint`
    - centralized SAST placeholder
    - `pre-test`, `test`, `post-test`
    - centralized policy-management placeholder
    - `pre-build`, `build`, `post-build`
- `.github/workflows/docker-build-deploy.yml`
  - build Docker image
  - push image to `ghcr.io`
  - pull the shared public `flask-service` chart from GHCR
  - run `helm upgrade --install` with a repo-owned values file
  - deploy the current commit SHA image through the shared chart and wait for readiness

## Consumer Example

```yaml
jobs:
  python-api-ci:
    uses: primetime-dev/.github/.github/workflows/python-api-ci.yml@main
```

```make
.PHONY: bootstrap pre-lint lint post-lint pre-test test post-test pre-build build post-build

bootstrap:
	uv sync --frozen

pre-lint:

lint:
	PYTHONPATH=src uv run --frozen python -m compileall src tests

post-lint:

pre-test:

test:
	PYTHONPATH=src uv run --frozen python -m unittest discover -s tests -p 'test_*.py'

post-test:

pre-build:

build:
	uv build

post-build:
```

## Consumer Example

```yaml
jobs:
  build-and-deploy:
    uses: primetime-dev/.github/.github/workflows/docker-build-deploy.yml@main
    with:
      image-name: demo-service-api
      release-name: demo-service-api
      namespace: demo-services
      values-file: deploy/values.yaml
    secrets:
      KUBE_CONFIG: ${{ secrets.KUBE_CONFIG }}
```

## Notes

- These workflows are intended for Python API repos with a `Makefile`, `Dockerfile`, `src/`,
  `tests/`, and `deploy/values.yaml`.
- Every repo should define the full target contract, even when some hooks are empty.
- `bootstrap` should install from `uv.lock` with a frozen sync so CI does not mutate or
  refresh dependency state on the fly.
- Deploy uses `helm upgrade --install` against the shared public `flask-service` chart
  and sets the current commit SHA as the image tag at deploy time.
- Helm deploys wait up to five minutes for Kubernetes resources to become ready.
