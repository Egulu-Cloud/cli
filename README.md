<img src="./logo.png" width="104" alt="Egulu Cloud">

# Egulu CLI

[![Release v0.1.2](docs/release.svg)](https://github.com/Egulu-Cloud/cli/releases/tag/v0.1.2) [![Systems · Linux · macOS · Windows](docs/runtime.svg)](#install) [![Apache License 2.0](docs/license.svg)](LICENSE)

Sign in with a passkey, inspect a project and run the same commands in CI.

[**Install**](#install) · [Deploy an app](#deploy-your-first-web-app) &nbsp; · &nbsp; [Sign in](#sign-in-and-list-locations) &nbsp; · &nbsp; [Documentation](https://docs.egulu.cloud/cli/index.html) &nbsp; · &nbsp; [API reference](https://docs.egulu.cloud/api/) &nbsp; · &nbsp; [Issues](https://github.com/Egulu-Cloud/cli/issues)

[![TERMINAL example — egulu --help egulu locations list](docs/example.png)](#sign-in-and-list-locations)

## Install

Install v0.1.2 from [NuGet](https://www.nuget.org/packages/egulu/0.1.2) or use the [standalone downloads](#standalone-downloads). Check your version with `egulu -v`. Run `egulu` for the quick start. To sign in to Egulu Cloud, run the `signin` command under `auth` with the public endpoints.

```sh
egulu auth signin --api https://api.egulu.cloud --portal https://console.egulu.cloud
```

### Package managers

| Platform | Install |
| --- | --- |
| .NET 10 SDK | `dotnet tool install --global egulu --version 0.1.2` from [NuGet](https://www.nuget.org/packages/egulu/0.1.2) |
| macOS on Apple Silicon | `brew install --cask egulu-cloud/tap/egulu` from the [Egulu tap](https://github.com/Egulu-Cloud/homebrew-tap) |
| Windows x64 | [Install with Scoop](#scoop) |
| Arch Linux x86-64 or ARM64 | [Build the package with makepkg](#arch-linux) |
| Linux x86-64 or ARM64 with Nix | [Run with Nix](#nix) |

For Aspire projects, use the [prerelease CLI](https://www.nuget.org/packages/egulu/0.1.325-alpha), [Egulu.Hosting](https://www.nuget.org/packages/Egulu.Hosting/0.1.325-alpha) and [Egulu.Templates](https://www.nuget.org/packages/Egulu.Templates/0.1.325-alpha). To install the CLI on a new development machine, run `dotnet tool install --global egulu --version 0.1.325-alpha`.

### Scoop

Add the Egulu Cloud bucket once, then install the CLI.

```powershell
scoop bucket add egulu-cloud https://github.com/Egulu-Cloud/cli.git
scoop install egulu-cloud/egulu
egulu --version
```

For a one-time installation, use the [standalone Scoop manifest](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.2/egulu.json).

### Arch Linux

Use the [PKGBUILD](packaging/arch/PKGBUILD) to package the release for your architecture. Run these commands as a regular user with Git and `base-devel` installed. Review the recipe before running `makepkg`.

```sh
git clone --depth 1 https://github.com/Egulu-Cloud/cli.git egulu-cli
cd egulu-cli/packaging/arch
less PKGBUILD
makepkg -si
egulu --version
```

### Nix

With flakes enabled, run the CLI directly.

```sh
nix run github:Egulu-Cloud/cli -- --version
```

To build a local copy, run `nix build github:Egulu-Cloud/cli` in an empty directory, then run `./result/bin/egulu --help`.

### Previous Linux packages (v0.1.0)

Download the package for your architecture and verify its SHA-256 digest before installing it.

| Format | Intel or AMD 64-bit | Arm 64-bit | SHA-256 |
| --- | --- | --- | --- |
| Debian | [amd64](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.0/egulu_0.1.0-1_amd64.deb) | [arm64](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.0/egulu_0.1.0-1_arm64.deb) | [Checksums](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.0/SHA256SUMS-deb) |
| RPM | [x86_64](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.0/egulu-0.1.0-1.x86_64.rpm) | [aarch64](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.0/egulu-0.1.0-1.aarch64.rpm) | [Checksums](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.0/SHA256SUMS-rpm) |

Open the downloaded file with the system package manager, then run `egulu --help` to verify the installation.

### Standalone downloads

The compressed archives include the executable and license. Choose [Windows x64](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.2/egulu-0.1.2-win-x64.zip), [macOS Arm64](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.2/egulu-0.1.2-osx-arm64.tar.gz), [Linux x64](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.2/egulu-0.1.2-linux-x64.tar.gz) or [Linux Arm64](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.2/egulu-0.1.2-linux-arm64.tar.gz). Verify the [archive checksums](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.2/SHA256SUMS-archives) before extracting.

Choose a standalone executable for your computer. Each download links directly to the **v0.1.2** release.

| Platform | Intel or AMD 64-bit | Arm 64-bit |
| --- | --- | --- |
| Linux | [x64](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.2/egulu-linux-x64) | [Arm64](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.2/egulu-linux-arm64) |
| macOS | — | [Apple silicon](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.2/egulu-osx-arm64) |
| Windows | [x64](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.2/egulu-win-x64.exe) | — |

Compare the file's SHA-256 digest with [SHA256SUMS](SHA256SUMS) before installing it. Use `sha256sum` on Linux, `shasum -a 256` on macOS, or `Get-FileHash` in PowerShell.

On **Linux or macOS**, rename the download to `egulu`. In the download directory, run the following to install it for your user account.

```sh
mkdir -p "$HOME/.local/bin"
install -m 755 egulu "$HOME/.local/bin/egulu"
export PATH="$HOME/.local/bin:$PATH"
egulu --help
```

On **Windows**, rename the download to `egulu.exe` and place it in a folder on your user `Path`. Open a new terminal and run `egulu --help`.

<details>
<summary>Install the .NET tool from a local package</summary>

Download [egulu.0.1.2.nupkg](https://github.com/Egulu-Cloud/cli/releases/download/v0.1.2/egulu.0.1.2.nupkg) into an empty directory. From that directory, use the .NET 10 SDK to install the tool.

```sh
dotnet tool install --global egulu --add-source . --version 0.1.2
egulu --help
```

</details>

## Sign in and list locations

Sign in with your passkey in the browser. The second command lists available locations without creating any resources.

```sh
egulu auth signin --api https://api.egulu.cloud --portal https://console.egulu.cloud
egulu locations list --api https://api.egulu.cloud
```

**Working on a remote machine?** Add `--device` to the sign-in command and follow the instructions on a device with a browser.

To see instances, replace `my-project` and `fi-hel1` with your project and a location from the list.

```sh
egulu instances list --project my-project --location fi-hel1 --api https://api.egulu.cloud
```

[Sign-in reference](https://docs.egulu.cloud/cli/auth/signin.html) · [Locations reference](https://docs.egulu.cloud/cli/locations/list.html)

## Deploy your first web app

Sign in with Egulu CLI v0.1.2 or later. Run these commands in a terminal. You need an existing project and permission to create a web app.

```sh
egulu auth signin --api https://api.egulu.cloud --portal https://console.egulu.cloud
egulu projects list --api https://api.egulu.cloud
egulu locations list --api https://api.egulu.cloud
```

Replace my-project with the part after projects/ in the project name. Use an available location and new names for the plan and the app. If you already have a FREE plan, skip the plan creation and use its ID. Creating the app deploys the starter. Let the template select its runtime.

```sh
egulu hosting-plans create demo-free --sku FREE --project my-project --location fi-hel1 --api https://api.egulu.cloud
egulu webapps create shop --template static --plan-id demo-free --project my-project --location fi-hel1 --api https://api.egulu.cloud
egulu webapps get shop --project my-project --location fi-hel1 --api https://api.egulu.cloud
```

When servingVerified is true, open the url from get. To replace the starter with your own app, save the following as app.json in your current directory. Each key is a path and each value is the file content. Include the complete source and leave out secrets.

```json
{
  "package.json": "{\"scripts\":{\"start\":\"node server.js\"}}",
  "server.js": "require('node:http').createServer((req, res) => res.end('Hello from Egulu Cloud')).listen(process.env.PORT || 8080, '0.0.0.0');"
}
```

Deploy the new revision. Repeat get until the serving revision matches the new production revision. Open the same URL to see Hello from Egulu Cloud. A Git-connected app can deploy the head of its configured branch without a file map.

```sh
egulu webapps deploy --web-app shop --files app.json --project my-project --location fi-hel1 --api https://api.egulu.cloud
egulu webapps get shop --project my-project --location fi-hel1 --api https://api.egulu.cloud
```

## Use the CLI in scripts

For automation, supply a short-lived access token through `PLAT_TOKEN`. It takes precedence over a saved sign-in. Keep tokens out of command history. Commands that start long-running operations wait for completion by default. Use `--no-wait` to receive the operation immediately.

| Exit | Meaning | What to check |
| ---: | --- | --- |
| 0 | Success | Continue the script. |
| 1 | Connection or service error | Check the API address and connectivity. |
| 2 | Invalid arguments | Run the command with `--help`. |
| 3 | Resource missing | Verify the project, location and resource name. |
| 4 | Conflict or failed precondition | Read the resource again before retrying. |
| 5 | Authentication or access denied | Check the active identity and permissions. |
| 6 | Quota, spending limit or verification required | Read the returned reason before retrying. |
| 7 | Approval required | Complete the approval step. |
| 8 | Wait timed out | Check the existing operation before resubmitting. |

## Releases and support

The [v0.1.2 release](https://github.com/Egulu-Cloud/cli/releases/tag/v0.1.2) includes [SHA-256 checksums](SHA256SUMS) and software bills of materials in SPDX format. This project uses the [Apache License 2.0](LICENSE).

- [Report a client issue](https://github.com/Egulu-Cloud/cli/issues) with your CLI version, operating system and CPU architecture. Include a minimal example using sample data.
- For help with your account or project, email [support@egulu.cloud](mailto:support@egulu.cloud).
- Report vulnerabilities privately to [security@egulu.cloud](mailto:security@egulu.cloud). Keep tokens, personal information and project details out of public issues.

[Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Security](SECURITY.md) · [Egulu Cloud](https://egulu.cloud/)
