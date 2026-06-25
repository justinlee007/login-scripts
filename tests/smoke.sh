#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_HOME="$(mktemp -d)"

cleanup() {
  rm -rf "$TMP_HOME"
}
trap cleanup EXIT

mkdir -p "$TMP_HOME/bin" "$TMP_HOME/.oh-my-zsh"

# Create the filenames expected by the login scripts under a temp HOME.
cp "$ROOT_DIR/common/.func" "$TMP_HOME/.func"
cp "$ROOT_DIR/common/.path" "$TMP_HOME/.path"
cp "$ROOT_DIR/bash/.bash_profile" "$TMP_HOME/.bash_profile"
cp "$ROOT_DIR/bash/.bashrc" "$TMP_HOME/.bashrc"
cp "$ROOT_DIR/bash/.bash_aliases" "$TMP_HOME/.bash_aliases"
cp "$ROOT_DIR/bash/.bash_prompt" "$TMP_HOME/.bash_prompt"
cp "$ROOT_DIR/zsh/.zprofile" "$TMP_HOME/.zprofile"
cp "$ROOT_DIR/zsh/.zshenv" "$TMP_HOME/.zshenv"
cp "$ROOT_DIR/zsh/.zshrc" "$TMP_HOME/.zshrc"
cp "$ROOT_DIR/zsh/.zsh_aliases" "$TMP_HOME/.zsh_aliases"
cp "$ROOT_DIR/zsh/.zsh_omzrc" "$TMP_HOME/.zsh_omzrc"

printf '%s\n' '# CI stub for Oh My Zsh loader' ':' > "$TMP_HOME/.oh-my-zsh/oh-my-zsh.sh"

HOME="$TMP_HOME" bash --noprofile --norc <<'EOF'
export PS1='$ '

source "$HOME/.bashrc" || true

type mountAndroid >/dev/null || exit 1
type jdk >/dev/null || exit 1
alias gs >/dev/null || exit 1
[ -n "${JAVA_HOME:-}" ] || exit 1
EOF

HOME="$TMP_HOME" zsh -f <<'EOF'
# CI stubs for external tools that may not be installed.
jenv() {
  if [ "${1:-}" = "init" ]; then
    echo ":"
  fi
  return 0
}

starship() {
  echo ":"
}

source "$HOME/.zshrc" || true

whence -w mountAndroid >/dev/null || exit 1
alias gs >/dev/null || exit 1
[ -n "${JAVA_HOME:-}" ] || exit 1
EOF

echo "Smoke checks passed."

