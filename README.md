# devcontainer-features

A collection of [Dev Container features](https://containers.dev/implementors/features/) for use in your `devcontainer.json`.

## Features

| Feature | Description | Version |
|---------|-------------|---------|
| [claude-code](src/claude-code) | Installs the Claude Code CLI | 0.1.0 |

## Usage

Add a feature to your `devcontainer.json`:

```jsonc
{
    "image": "mcr.microsoft.com/devcontainers/base:ubuntu",
    "features": {
        "ghcr.io/kamilturek/devcontainer-features/claude-code:0": {}
    }
}
```

## Available Features

### `claude-code`

Installs the [Claude Code](https://claude.ai/product/claude-code) CLI (`claude`) using the official Anthropic installer.

```jsonc
{
    "features": {
        "ghcr.io/kamilturek/devcontainer-features/claude-code:0": {}
    }
}
```

After the container starts, run:

```sh
claude --version
```

**Supported platforms:** Linux (x86_64, arm64)

## Development

### Prerequisites

- [Docker](https://www.docker.com/)
- [devcontainer CLI](https://github.com/devcontainers/cli): `npm install -g @devcontainers/cli`

### Running tests locally

```sh
devcontainer features test -f claude-code --base-image mcr.microsoft.com/devcontainers/base:ubuntu .
```

### Publishing

Features are published to the GitHub Container Registry automatically when a release is created on GitHub.

They are available at:

```
ghcr.io/kamilturek/devcontainer-features/<feature-id>:<major-version>
```
