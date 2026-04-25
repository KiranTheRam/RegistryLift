# RegistryLift

RegistryLift is an interactive command-line helper for building Docker images with
`docker buildx` and pushing them directly to a Docker registry. It is designed for
small homelab and deployment workflows where the same project may need images for
Raspberry Pi devices, x86 Linux servers, or another Docker platform.

## Features

- Interactive prompts for Dockerfile, platform, image name, tag, and registry.
- Built-in platform choices for `linux/arm64` and `linux/amd64`.
- Custom Docker platform support.
- Direct push with `docker buildx build --push`.
- Host-networked builds by default, with an option to override the network mode.
- Environment-variable defaults for registry and build network.

## Requirements

- Bash
- Docker with the Buildx plugin
- `curl`, `find`, and `sed`
- Access to a Docker registry

If your registry uses plain HTTP, configure Docker on the build machine to allow
that registry as an insecure registry. For example:

```json
{
  "insecure-registries": ["registry.example.local:5000"]
}
```

Then restart Docker and verify the registry appears in Docker's insecure registry
configuration:

```bash
docker info | grep -A5 "Insecure Registries"
```

## Install

Clone the repository and run the installer:

```bash
git clone git@github.com:KiranTheRam/RegistryLift.git
cd RegistryLift
chmod +x bin/registry-lift install.sh
./install.sh
```

The installer creates a symlink at `~/.local/bin/registry-lift`. Make sure
`~/.local/bin` is on your `PATH`.

## Usage

From any project that contains a `Dockerfile`, run:

```bash
registry-lift
```

RegistryLift will ask which Dockerfile to use, which platform to build for, the
image name, tag, and target registry. By default it uses `localhost:5000`; set
your registry with either a flag or an environment variable.

Use a specific registry:

```bash
registry-lift --registry registry.example.local:5000
```

Preselect values while keeping the final confirmation:

```bash
registry-lift --image my-app --tag latest --platform linux/arm64
```

Skip the final confirmation:

```bash
registry-lift --image my-app --tag latest --platform linux/amd64 --yes
```

Use a different Docker build network mode:

```bash
registry-lift --network default
```

Set persistent defaults for a shell session:

```bash
export REGISTRY_LIFT_REGISTRY=registry.example.local:5000
export REGISTRY_LIFT_BUILD_NETWORK=host
```

## Options

```text
--registry HOST:PORT   Override the registry host
--dockerfile PATH      Preselect Dockerfile path
--image NAME           Preselect image name
--tag TAG              Preselect image tag
--platform VALUE       Preselect build platform, such as linux/arm64
--network VALUE        Docker build network mode
--context PATH         Override docker build context
--yes                  Skip final confirmation
--help                 Show help
```

## Notes

- Image names are normalized to lowercase Docker-compatible names.
- The default build network is `host`; override it with `--network` or
  `REGISTRY_LIFT_BUILD_NETWORK` if a project requires Docker's default build
  network.
- The image is pushed directly to the registry and is not loaded into the local
  Docker image store unless your builder is configured to do so.
