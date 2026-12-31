# Root-Me — Setup Guide

## Requirements

Install the following:

- Docker Engine
- Docker Compose v2
- Git

Verify your installation:

```bash
docker --version
docker compose version
```

## Clone the repository

```bash
git clone https://github.com/fcksh/root-me.git
cd root-me
```

## Build the image

```bash
docker compose build
```

## Start the playground

```bash
docker compose run --rm root-me
```

You should see the Root-Me welcome banner and receive a shell as the `player` user.

Verify your access:

```bash
id
```

## Exit the playground

```bash
exit
```

The container is automatically removed because it was started with `--rm`.

## Rebuild the playground

If you modify the Dockerfile or challenge files:

```bash
docker compose build --no-cache
```

## Cleanup

Remove the locally built image:

```bash
docker compose down --rmi local --volumes
```

## Troubleshooting

### Docker permission denied

On Linux, ensure your user has permission to access the Docker daemon.

### Build failures

Check your internet connection and Docker Hub availability.

### Container exits immediately

Run the playground interactively:

```bash
docker compose run --rm root-me
```

## Safety

Root-Me is intentionally vulnerable.

- Run it only in an isolated lab environment.
- Do not expose the container to public networks.
- Do not mount sensitive host directories.
- Do not use the Docker socket inside the container.
- Use disposable environments when testing potentially dangerous exploits.