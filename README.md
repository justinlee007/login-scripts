# login-scripts

Reusable shell startup scripts for macOS-focused Bash and Zsh environments.

This repository contains dotfile-style login/profile scripts, aliases, shared functions, and prompt configuration that can be used as a 
personal shell setup baseline.

## Features

- Bash and Zsh startup configuration (`.bash_profile`, `.bashrc`, `.zprofile`, `.zshrc`)
- Shared cross-shell helpers in `common/`
- Alias collections for Git and developer workflows
- Prompt setup (custom Bash prompt + Starship config for Zsh)
- CI validation with syntax, lint, format, and smoke tests

## Layout

```text
.
├── bash/
│   ├── .bash_profile
│   ├── .bashrc
│   ├── .bash_aliases
│   └── .bash_prompt
├── common/
│   ├── .func
│   └── .path
├── zsh/
│   ├── .zprofile
│   ├── .zshenv
│   ├── .zshrc
│   ├── .zsh_aliases
│   └── .zsh_omzrc
├── starship/
│   └── starship.toml
└── tests/
	└── smoke.sh
```

## Getting Started

These scripts are designed as dotfiles. A common pattern is to symlink files from this repo into your home directory.

Example:

```zsh
ln -sf "$PWD/bash/.bash_profile" "$HOME/.bash_profile"
ln -sf "$PWD/bash/.bashrc" "$HOME/.bashrc"
ln -sf "$PWD/bash/.bash_aliases" "$HOME/.bash_aliases"
ln -sf "$PWD/bash/.bash_prompt" "$HOME/.bash_prompt"

ln -sf "$PWD/common/.func" "$HOME/.func"
ln -sf "$PWD/common/.path" "$HOME/.path"

ln -sf "$PWD/zsh/.zprofile" "$HOME/.zprofile"
ln -sf "$PWD/zsh/.zshenv" "$HOME/.zshenv"
ln -sf "$PWD/zsh/.zshrc" "$HOME/.zshrc"
ln -sf "$PWD/zsh/.zsh_aliases" "$HOME/.zsh_aliases"
```

## Prerequisites (Environment-Dependent)

Some script behavior references tools that may or may not be installed on a given machine:

- `brew` (Homebrew)
- `jenv`
- `starship`
- Oh My Zsh (`$HOME/.oh-my-zsh`)

If a tool is missing, related setup lines may fail or be skipped depending on shell behavior.

## Testing

### Smoke Test (`tests/smoke.sh`)

The smoke test validates that key shell startup scripts can be sourced in isolated temporary environments and that expected symbols are 
present (functions, aliases, and core env vars).

Run locally:

```zsh
chmod +x tests/smoke.sh
tests/smoke.sh
```

Expected success output includes:

```text
Smoke checks passed.
```

### What CI validates

The GitHub Actions workflow in `.github/workflows/validate-login-scripts.yml` runs:

- Bash syntax checks (`bash -n`)
- Zsh syntax checks (`zsh -n`)
- ShellCheck linting
- `shfmt -d` formatting checks
- `tests/smoke.sh`

## Customization Notes

- Update paths in `common/.path` to match your local installation locations.
- Review aliases in `bash/.bash_aliases` and `zsh/.zsh_aliases` for your preferred Git flow.
- Adjust prompt behavior in `bash/.bash_prompt` and `starship/starship.toml`.

## Contributing

Contributions are welcome. For script changes, please run the smoke test locally and keep shell syntax/lint clean.
