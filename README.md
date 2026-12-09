<h1 align="center">Default Backend</h1>

<p align="center">
  <strong>A one-page 404 site in a small container image, to be the default backend of a load balancer or Kubernetes ingress, so unknown hosts and paths get a clean "Page Not Found" instead of a bare error.</strong>
</p>

<p align="center">
  <a href="https://github.com/meysam81/default-backend/actions/workflows/ci.yml"><img alt="CI" src="https://img.shields.io/github/actions/workflow/status/meysam81/default-backend/ci.yml?branch=main&label=CI&logo=githubactions&logoColor=white&style=flat-square"></a>
  <a href="https://github.com/meysam81/default-backend/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/meysam81/default-backend?label=release&logo=github&style=flat-square"></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/github/license/meysam81/default-backend?style=flat-square"></a>
  <a href="https://developer.mend.io/github/meysam81/default-backend"><img alt="Renovate" src="https://img.shields.io/badge/renovate-enabled-1f8b4c?logo=renovatebot&logoColor=white&style=flat-square"></a>
  <br>
  <a href="https://hub.docker.com/r/meysam81/default-backend"><img alt="Docker Hub pulls" src="https://img.shields.io/docker/pulls/meysam81/default-backend?logo=docker&logoColor=white&style=flat-square"></a>
  <a href="https://hub.docker.com/r/meysam81/default-backend"><img alt="Docker image size" src="https://img.shields.io/docker/image-size/meysam81/default-backend/latest?logo=docker&logoColor=white&style=flat-square"></a>
  <a href="https://static-web-server.net/"><img alt="Served by static-web-server" src="https://img.shields.io/badge/served%20by-static--web--server-2496ED?logo=docker&logoColor=white&style=flat-square"></a>
  <a href="https://github.com/meysam81/default-backend/pkgs/container/default-backend"><img alt="linux/amd64 and linux/arm64" src="https://img.shields.io/badge/arch-amd64%20%7C%20arm64-2496ED?logo=linux&logoColor=white&style=flat-square"></a>
  <a href="#verify-the-image"><img alt="Image signed with cosign" src="https://img.shields.io/badge/signed-cosign-5b3cc4?logo=sigstore&logoColor=white&style=flat-square"></a>
</p>

A load balancer needs somewhere to send requests that match no rule. Left alone, that is usually a
blank error page from the proxy. Point it at this image instead and visitors get a plain 404 page
with a dark mode and a layout that fits a phone. The page is one HTML file with no scripts and no
external requests, and it uses the system font.

![The 404 page in dark mode](./docs/static/index.png)

## Quick start

```bash
docker run -dp 8000:8000 --name default-backend \
  ghcr.io/meysam81/default-backend
```

Then visit http://localhost:8000

The image is also on Docker Hub as `meysam81/default-backend`, for `linux/amd64` and
`linux/arm64`. It is about 4 MB to download. `:latest` is the newest CI build of `main`, not the
newest release: pin `:v<version>` for a release.

## What it answers

| Request               | Answer                                         |
| --------------------- | ---------------------------------------------- |
| `/` and `/index.html` | `200` with the page                            |
| any other path        | `404` with the same page                       |
| `/health`             | `200`, for load balancer and Kubernetes probes |
| a `POST`              | `405`                                          |

The server is [static-web-server](https://static-web-server.net/) on port 8000, so its `SERVER_*`
environment variables apply, for example `-e SERVER_PORT=9000`. The image has no shell. It sends no
security headers.

## Use it with a load balancer

### Nginx

Send everything that no other `server` block claims to the container:

```nginx
server {
    listen 80 default_server;
    server_name _;

    location / {
        proxy_pass http://localhost:8000;
    }
}
```

### Kubernetes Ingress

Run the image as a Deployment behind a Service, then name that Service as the default backend of an
Ingress. `spec.defaultBackend` is part of the Kubernetes Ingress API:

```yaml
spec:
  defaultBackend:
    service:
      name: default-backend
      port:
        number: 8000
```

ingress-nginx takes the same Service through its controller flag
`--default-backend-service=<namespace>/default-backend`. A ready-made Kustomization is in
[meysam81/kustomizations](https://github.com/meysam81/kustomizations/tree/main/default-backend).

## Verify the image

Images are signed with cosign through GitHub Actions:

```bash
cosign verify ghcr.io/meysam81/default-backend:v<version> \
  --certificate-identity-regexp "https://github\.com/meysam81/.+" \
  --certificate-oidc-issuer "https://token.actions.githubusercontent.com"
```

## Contributing and license

To change the page or the image, see [CONTRIBUTING.md](CONTRIBUTING.md). Report vulnerabilities
privately, as [SECURITY.md](SECURITY.md) describes. The project is licensed under the
[MIT License](LICENSE).

---

If a stray request got a clean 404 page from this image, a
[star](https://github.com/meysam81/default-backend) helps other people find it.
