# egulu CLI

Command-line client for the Egulu Cloud HTTP API (`/v1`), generated from the OpenAPI 3.1 contract.

## Get v0.1.0

Choose your operating system and CPU from the [release downloads](https://github.com/Egulu-Cloud/cli/releases/tag/v0.1.0). Linux builds support x64 and arm64. The macOS build targets Apple silicon and the Windows build targets x64. The .NET tool package is also available there.

## Installation

Download the binary for your platform and name it `egulu` (Windows users should use `egulu.exe`). On Linux or macOS run `chmod +x egulu`. Put the binary in a directory on your PATH, then run `egulu --help`.

If you prefer the .NET tool, run this from the directory containing the downloaded package.

```sh
dotnet tool install --global egulu --add-source . --version 0.1.0
```

## Authentication and usage

```sh
egulu auth signin --api https://api.egulu.cloud
egulu locations list --api https://api.egulu.cloud
egulu instances list --project my-project --location fi-hel1 --api https://api.egulu.cloud
```

Environment variables follow the `PLAT_*` prefix (`PLAT_API`, `PLAT_TOKEN`, `PLAT_CA_FILE`). Long-running mutations wait on `:wait` unless `--no-wait` is passed.

## Exit codes

- `0`: success
- `1`: transport or server error
- `2`: usage error
- `3`: resource not found
- `4`: conflict or precondition failure (`409`, `412`)
- `5`: authentication or permission failure
- `6`: quota, spend cap, or verification required
- `7`: approval required
- `8`: operation wait timed out

## Licence

Licensed under the Apache License, Version 2.0 (`Apache-2.0`). See `LICENSE`.

## Downloads and support

[Version 0.1.0](https://github.com/Egulu-Cloud/cli/releases/tag/v0.1.0) includes SHA-256 checksums and a software bill of materials. Download the assets and SHA256SUMS into one directory and run `sha256sum -c SHA256SUMS` on Linux to check the files.

[Developer guide](https://egulu.cloud/developers) · [API reference](https://docs.egulu.cloud/api/) · [Report a problem](https://github.com/Egulu-Cloud/cli/issues) · [Private support](https://egulu.cloud/contact)

Keep tokens, personal information and project data out of public issues.
