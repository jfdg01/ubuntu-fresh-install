#!/bin/bash

# --- 1. Identity Configuration ---
EMAIL="${GIT_EMAIL:-javier.fco.dibo.gomez@gmail.com}"
NAME="${GIT_NAME:-Javier Dibo Gomez}"

if [ -z "$GIT_EMAIL" ] || [ -z "$GIT_NAME" ]; then
    echo "💡 Using default identity: $NAME <$EMAIL>"
    echo "   (To change, run: GIT_NAME='Your Name' GIT_EMAIL='your@email.com' ./setup.sh)"
fi


echo "🚀 Starting automated SSH and Git setup..."

# --- 2. Install dependencies (xclip) ---
echo "📦 Checking and installing dependencies..."
if ! command -v xclip &> /dev/null; then
    sudo apt-get update && sudo apt-get install -y xclip
else
    echo "✅ xclip is already installed."
fi


# --- 3. Generate SSH Key ---
mkdir -p ~/.ssh
chmod 700 ~/.ssh

if [ ! -f ~/.ssh/id_ed25519 ]; then
    echo "🔑 Generating SSH key..."
    if ssh-keygen -t ed25519 -C "$EMAIL" -f ~/.ssh/id_ed25519 -N ""; then
        echo "✅ SSH key generated successfully."
    else
        echo "❌ Error: SSH key generation failed."
        exit 1
    fi
else
    echo "✅ SSH key already exists."
fi

# Set correct permissions for keys
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub


# --- 4. Automate SSH Agent in .bashrc ---
if ! grep -q "ssh-agent" ~/.bashrc; then
    echo "📝 Adding SSH agent automation to .bashrc..."
    cat << 'EOF' >> ~/.bashrc

# --- Start SSH Agent automatically ---
if [ -z "$SSH_AUTH_SOCK" ]; then
   eval "$(ssh-agent -s)" > /dev/null
fi
if ! ssh-add -l > /dev/null 2>&1; then
   ssh-add ~/.ssh/id_ed25519 2>/dev/null
fi
EOF
fi

# --- 5. Global Git Config ---
echo "⚙️ Configuring Git globals..."
git config --global user.name "$NAME"
git config --global user.email "$EMAIL"
git config --global init.defaultBranch main

# --- 6. Finalizing & Copying to Clipboard ---
echo "-------------------------------------------------------"
echo "✅ SETUP COMPLETE!"

# Copy to clipboard using xclip
if [ -f ~/.ssh/id_ed25519.pub ]; then
    xclip -selection clipboard < ~/.ssh/id_ed25519.pub
    echo "📋 Your Public Key has been COPIED to your clipboard."
    echo "-------------------------------------------------------"
    echo "Next Steps:"
    echo "1. Go to GitHub -> Settings -> SSH and GPG keys."
    echo "2. Click 'New SSH Key' and Paste (Ctrl+V)."
    echo "3. Run: source ~/.bashrc && ssh -T git@github.com"
else
    echo "❌ Error: Public key file not found."
fi
echo "-------------------------------------------------------"