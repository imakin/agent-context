#!/usr/bin/env bash
# Clone the agent-context framework into ./agent-context. Run it from your workspace root.
#
# Usage: install.sh [--lang en|id]   en = branch main (default), id = Indonesian
#        install.sh --install        copy this script to ~/.local/bin/agent-context-install.sh
# Set AGENT_CONTEXT_REPO to clone from another URL, e.g. git@github.com:imakin/agent-context.git
set -euo pipefail

repo="${AGENT_CONTEXT_REPO:-https://github.com/imakin/agent-context.git}"
branch="main"
bindir="$HOME/.local/bin"
installed="$bindir/agent-context-install.sh"

install_self() {
  local src="${BASH_SOURCE[0]:-}"
  if [ ! -f "$src" ]; then
    echo "install.sh: --install must run from a file, e.g. bash agent-context/install.sh --install" >&2
    exit 1
  fi
  mkdir -p "$bindir"
  if [ ! "$src" -ef "$installed" ]; then
    cp "$src" "$installed"
  fi
  chmod +x "$installed"
  echo "Installed $installed"
  case ":$PATH:" in
    *":$bindir:"*) ;;
    *)
      local rc="~/.bashrc"
      [ "${SHELL##*/}" = "zsh" ] && rc="~/.zshrc"
      echo "$bindir is not in your PATH yet. Add it, then open a new terminal:"
      echo "  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> $rc"
      ;;
  esac
}

case "${1:-}" in
  "") ;;
  --install) install_self; exit 0 ;;
  --lang)
    case "${2:-}" in
      en) branch="main" ;;
      id) branch="id" ;;
      *) echo "install.sh: --lang must be en or id" >&2; exit 1 ;;
    esac ;;
  *) echo "usage: install.sh [--lang en|id] | --install" >&2; exit 1 ;;
esac

target="$PWD/agent-context"
if [ -e "$target" ]; then
  echo "install.sh: $target already exists; not overwriting it" >&2
  exit 1
fi

echo "Cloning agent-context (branch $branch) into $target"
git clone --branch "$branch" "$repo" "$target"
git -C "$target" remote rename origin original-repo

cat <<EOF

Done. The remote "original-repo" points to the framework.
- Keep your context in your own private repository:
    git -C agent-context remote add origin <your-private-repo-url>
    git -C agent-context push -u origin HEAD
- Pull framework updates later:
    git -C agent-context pull original-repo $branch
Next: read agent-context/PROMPTS.md and start your agent with prompt #1.
EOF

if [ ! -e "$installed" ]; then
  cat <<EOF

Tip: install this script as the command agent-context-install.sh, so you can set up the
next workspace with just "agent-context-install.sh":
    bash agent-context/install.sh --install
EOF
fi
