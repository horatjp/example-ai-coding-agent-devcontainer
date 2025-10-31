#!/bin/bash
# Post-create script for DevContainer

echo "🚀 Running post-create setup..."


# Command history setup
sudo mkdir -p /commandhistory
sudo touch /commandhistory/.zsh_history
sudo chown -R "$(whoami):$(whoami)" /commandhistory


# Claude Code
if [ -d "$HOME/.claude" ]; then
  sudo chown -R "$(whoami):$(whoami)" "$HOME/.claude"
fi
if ! npm install -g @anthropic-ai/claude-code; then
  echo "⚠️  Failed to install @anthropic-ai/claude-code"
fi

# Codex
if [ -d "$HOME/.codex" ]; then
  sudo chown -R "$(whoami):$(whoami)" "$HOME/.codex"
fi
if ! npm install -g @openai/codex; then
  echo "⚠️  Failed to install @openai/codex"
fi

# Gemini CLI
if [ -d "$HOME/.gemini" ]; then
  sudo chown -R "$(whoami):$(whoami)" "$HOME/.gemini"
fi
if ! npm install -g @google/gemini-cli; then
  echo "⚠️  Failed to install @google/gemini-cli"
fi

# GitHub Copilot CLI
if [ -d "$HOME/.config" ]; then
  sudo chown -R "$(whoami):$(whoami)" "$HOME/.config"
fi
if ! npm install -g @github/copilot; then
  echo "⚠️  Failed to install @github/copilot"
fi


# Resolve MCP settings by merging .devcontainer/mcp.json.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
MCP_SOURCE="$SCRIPT_DIR/mcp.json"

merge_mcp_config() {
  local destination="$1"
  local dest_dir
  dest_dir="$(dirname "$destination")"
  mkdir -p "$dest_dir"

  local tmp
  tmp="$(mktemp)"

  if [ -f "$destination" ]; then
    # 既存ファイルがある場合: mcpServersセクションをマージ
    if jq --argfile src "$MCP_SOURCE" \
      '.mcpServers = ((.mcpServers // {}) * ($src.mcpServers // {}))' \
      "$destination" > "$tmp" 2>/dev/null; then
      mv "$tmp" "$destination"
      echo "  ✓ Merged MCP config to $destination"
    else
      # jqが失敗した場合は上書き
      cp "$MCP_SOURCE" "$destination"
      rm -f "$tmp"
      echo "  ✓ Replaced invalid config at $destination"
    fi
  else
    # ファイルが存在しない場合: 新規作成
    cp "$MCP_SOURCE" "$destination"
    rm -f "$tmp"
    echo "  ✓ Created new MCP config at $destination"
  fi
}

if [ -f "$MCP_SOURCE" ]; then
  if command -v jq >/dev/null 2>&1; then
    echo "🔄 Syncing MCP configuration..."

    GEMINI_SETTINGS="$HOME/.gemini/settings.json"
    merge_mcp_config "$GEMINI_SETTINGS"

    CLAUDE_PROJECT_MCP="$PROJECT_ROOT/.mcp.json"
    merge_mcp_config "$CLAUDE_PROJECT_MCP"
  else
    echo "⚠️  jq not available; skipping MCP sync."
  fi
else
  echo "⚠️  MCP source config not found at $MCP_SOURCE; skipping MCP sync."
fi


echo "✨ Post-create setup complete!"
