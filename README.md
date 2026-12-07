# web-work-shop

An Astro frontend with Rust data models and generated TypeScript bindings.

## Documentation

- [Product and technical documentation source](./docs/documentation.typ)
- [Product and technical documentation PDF](./docs/documentation.pdf)
- [Necklace customizer workflow](./docs/CUSTOMIZER_WORKFLOW.md)
- [Software requirements specification source](./docs/SRS.typ)
- [Project management plan source](./docs/project-management-plan.typ)
- [Test management plan source](./docs/test-management.typ)
- [Code review record source](./docs/code-review.typ)

Build the single submission-ready product documentation PDF, including the
SRS, project plan, test plan, review record, and rendered PlantUML diagrams:

```sh
just docs-pdf
```

This compiles `docs/documentation.typ` to `docs/documentation.pdf`, rendering
its PlantUML sources as SVG images first. The export requires PlantUML,
Graphviz, and Typst to be installed and available on `PATH`.

## Prerequisites

- [Node.js](https://nodejs.org/) 22.12 or newer
- npm
- [GitHub CLI](https://cli.github.com/) for issue branch and pull request
  automation
- [Rust](https://www.rust-lang.org/tools/install) and Cargo
- [`cargo-watch`](https://github.com/watchexec/cargo-watch) for development
  hot reloading
- [just](https://github.com/casey/just#installation)
- PlantUML, Graphviz, and Typst to export the project documentation

## Install

From the repository root, run:

```sh
just install
```

This installs the frontend dependencies, downloads the Rust dependencies, and
tries to install missing PDF-export tools with apt, dnf, or pacman on Linux,
Snap for Typst on Ubuntu when available, Homebrew on macOS, or Winget for
Typst and Chocolatey for the other tools on Windows. The package manager may
prompt for administrator authorization. If no supported package manager is
available, install PlantUML, Graphviz, and Typst manually. The
repository automation scripts use Node.js and do not require Bash or `jq`.

## Git hooks

Install the repository's local Git hooks with:

```sh
just setup-hooks
```

The `prepare-commit-msg` hook prefixes commit messages on branches such as
`feat/be/13-jewelry-model` with `feat(be): `. Re-running the hook does not
duplicate an existing prefix.

## Issue branches

Create a branch interactively with a concise, human-chosen description:

```sh
just branch
```

The command asks for an issue number, retrieves its `type: <value>` and
`area: <value>` labels through the GitHub CLI, and asks for a short
description. It then creates a branch using the
`type/area/issue-description` convention from the current `HEAD`. For example,
issue `13` with `type: feat` and `area: be`, followed by `jewelry-model`,
creates `feat/be/13-jewelry-model`. Labels are validated against
[`.github/taxonomy.json`](./.github/taxonomy.json), and Git validates the final
branch name. Run `gh auth login` first if the GitHub CLI is not authenticated.

When the work is ready, create and configure its pull request with:

```sh
just pr
```

This pushes the current branch with upstream tracking, creates a PR title such
as `feat(3d): ring refraction`, applies the matching `type:` and `area:`
labels, and adds `Closes #13` to the PR body. The command expects the current
branch to follow the `type/area/issue-description` convention.

Pull request titles are checked against Conventional Commits by the
`Semantic PR title` workflow. Titles must use one of the supported types and
include a project scope, for example `feat(be): add jewelry model`. The
`Semantic PR title` job is configured as a required status check on `main`.

The supported commit and pull request types and scopes are listed in
[`.github/taxonomy.json`](./.github/taxonomy.json).

## Run in development

Start the frontend development server with:

```sh
just dev
```

`just dev` watches backend Rust changes with `cargo-watch`. After each change,
it regenerates the TypeScript bindings with `cargo test`, and Astro hot reloads
when the generated files change.

The service is available at:

- Frontend: http://localhost:4321

Press `Ctrl+C` to stop the service.

To run the frontend:

```sh
just frontend
```

Frontend TypeScript types generated from Rust models are written to
[`apps/frontend/src/types`](./apps/frontend/src/types). Regenerate them after
changing an exported Rust model with:

```sh
just generate-types
```

## Build and check

```sh
just build
just check
```

The command definitions are in [`justfile`](./justfile).

## Figma MCP

The repository includes a project-scoped VS Code MCP configuration in
[`.vscode/mcp.json`](./.vscode/mcp.json) for the official Figma remote server.
It provides two authentication options:

- `figma`: OAuth authentication managed by VS Code.
- `figma-token`: personal access token authentication. VS Code securely
  prompts for the token and does not save it in the repository.

To use the token option, create a Figma personal access token, start the
`figma-token` server from the MCP panel, and enter the token when prompted.
Do not replace the placeholder in `mcp.json` with the token itself.

To verify the configuration:

```sh
just mcp-check
```

After opening the repository in VS Code, start either server from the MCP
panel. For `figma`, complete the browser authentication flow. Then provide a
Figma file or frame link to Copilot when asking it to implement the design.
