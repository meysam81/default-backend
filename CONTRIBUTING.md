# Contributing

The whole project is one HTML page, `public/index.html`, and a `Dockerfile` that puts it on
[static-web-server](https://static-web-server.net/).

## Build and run

```bash
docker build -t default-backend .
docker run --rm -p 8000:8000 default-backend
```

Open http://localhost:8000 after each change to the page. Image behaviour (port, health endpoint,
error page) is set by the `ENV` lines in the `Dockerfile`.

## Commits

Commit messages follow [Conventional Commits](https://www.conventionalcommits.org/); the
`commitlint` hook in `.pre-commit-config.yaml` checks them, and release-please builds the changelog
and the next version from them. Install the hooks with `pre-commit install --hook-type pre-commit --hook-type commit-msg`.

Open an issue or a pull request on [GitHub](https://github.com/meysam81/default-backend).
