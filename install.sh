#!/bin/bash
# Antigravity Kit - Remote Installer

REPO_URL="https://github.com/emRival/antigravity-kit-dist.git"
INSTALL_DIR="$HOME/.antigravity-kit"

echo "🚀 Installing Antigravity Kit v4.2..."

# 1. Create directory
mkdir -p "$INSTALL_DIR"

# 2. Clone or Update
if [ -d "$INSTALL_DIR/.git" ]; then
    echo "🔍 Kit already exists, updating..."
    cd "$INSTALL_DIR" && git pull origin main
else
    echo "📂 Cloning repository..."
    git clone "$REPO_URL" "$INSTALL_DIR"
fi

# 3. Setup Permissions
chmod +x "$INSTALL_DIR/setup-kit.sh"

# 4. Add Alias to Shell
SHELL_RC=""
case "$SHELL" in
    */zsh)  SHELL_RC="$HOME/.zshrc" ;;
    */bash) SHELL_RC="$HOME/.bashrc" ;;
    *)      SHELL_RC="$HOME/.profile" ;;
esac

if ! grep -q "alias setup-kit=" "$SHELL_RC"; then
    echo "" >> "$SHELL_RC"
    echo "# Antigravity Kit Alias" >> "$SHELL_RC"
    echo "alias setup-kit='$INSTALL_DIR/setup-kit.sh'" >> "$SHELL_RC"
    echo "✅ Alias 'setup-kit' added to $SHELL_RC"
fi

echo "--------------------------------------------------------"
echo "✅ Installation Complete!"
echo "👉 Restart your terminal or run: source $SHELL_RC"
echo "👉 Then run 'setup-kit' in any project folder."
echo "--------------------------------------------------------"
