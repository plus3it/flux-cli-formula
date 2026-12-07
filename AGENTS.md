# Agent Instructions

Before starting any task in this repository:

1. Run `make agents/sync`. It writes the shared Plus3 IT instructions for this repository's tardigrade-ci version to `.agents/plus3it/AGENTS.md`.
2. Read `.agents/plus3it/AGENTS.md` and follow it together with this file. If the sync fails, tell the user, and don't guess the conventions.

These rules always apply, even without the shared instructions:

- Don't push, open pull requests, publish releases, or apply infrastructure changes unless the user asks. List those steps for a person in your final report.
- Don't edit files under `.agents/plus3it/`; they are generated and overwritten by the sync.

@.agents/plus3it/AGENTS.md


## Repository-specific

### Purpose

This formula installs the Flux CLI (`flux`) and sets up its shell and container-runtime environment. It supports Linux and Windows. `flux-cli` includes `flux-cli.package` and `flux-cli.config`. On Linux, the package state downloads the Flux release archive to `/tmp` and extracts it to `/usr/local/bin`. On Windows, it extracts the archive to `C:\Program Files\FluxCLI\` and adds that directory to the PATH. The config state adds bash completion, podman socket and `DOCKER_HOST` setup, and a `/etc/skel/.kube` directory on Linux. On Windows, it adds PowerShell completion and environment scripts to the global PowerShell profiles. Each state has a `clean` counterpart: `flux-cli.clean`, `flux-cli.package.clean`, and `flux-cli.config.clean`. The install states read `pkg.download_uri` from `mapdata` (pillar `flux-cli:lookup:pkg:download_uri`). If it is empty, the state looks up the latest release through the GitHub API. CI tests Linux on AlmaLinux 8 and 9, and Windows on `windows-2019`, `windows-2022`, and `windows-2025`. All jobs test the `flux-cli` state.

### Formula-specific files

- `flux-cli/package/lin_install.sls`, `lin_clean.sls`, `win_install.sls`, `win_clean.sls`: the OS-specific work. `install.sls` and `clean.sls` in the same directory choose between them by `grains.kernel`.
- `flux-cli/config/lin_file.sls`, `lin_clean.sls`, `win_file.sls`, `win_clean.sls`: the same split for the config states. `config/init.sls` includes only `file.sls`, and `config/clean.sls` is the clean counterpart.
- `flux-cli/_mapdata/`: template-formula helper that dumps `mapdata` to a file.
- `flux-cli/parameters/`: only `defaults.yaml`, `os_family/RedHat.yaml`, `os_family/Windows.yaml`, and `osarch/*.yaml` exist. The states read only `pkg.download_uri` and `arch` (set in `osarch/*.yaml`) from `mapdata`.
