# 🚀 SSH & Git Automation Setup

A robust, secure, and idempotent script to automate the setup of SSH keys and Git global configuration on Ubuntu/Debian systems.

## ✨ Features

- 🔑 **SSH Key Generation:** Automatically generates a secure `ed25519` SSH key if one doesn't exist.
- 🛡️ **Security Hardening:** Automatically applies recommended permissions (`700` for `~/.ssh`, `600` for private keys).
- 🔄 **SSH Agent Automation:** Adds logic to your `.bashrc` to ensure the SSH agent is always ready.
- ⚙️ **Git Config:** Configures your global user name, email, and default branch (`main`).
- 📋 **Clipboard Sync:** Copies your new public key to the clipboard automatically using `xclip`.
- ⚡ **Idempotent:** Safe to run multiple times without duplicating configurations.

## 🚀 Quick Start

Ensure the script is executable and run it:

```bash
chmod +x setup.sh
./setup.sh
```

### 🛠️ Customization

You can override the default Git identity using environment variables:

```bash
GIT_NAME="Your Name" GIT_EMAIL="your@email.com" ./setup.sh
```

## 🔒 Security

The script follows industry best practices for SSH security:
- **Directory:** `~/.ssh` is set to `700` (drwx------).
- **Private Key:** `id_ed25519` is set to `600` (-rw-------).
- **Public Key:** `id_ed25519.pub` is set to `644` (-rw-r--r--).

## 📝 Next Steps After Running

1.  **Add to GitHub:** The script copies your public key to the clipboard. Go to [GitHub SSH Settings](https://github.com/settings/keys) and paste it.
2.  **Activate:** run `source ~/.bashrc` to start the agent in your current session.
3.  **Test:** Run `ssh -T git@github.com` to verify your connection.
