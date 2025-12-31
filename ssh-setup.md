# SSH Setup Ubuntu

# 🐧 Fresh Ubuntu SSH & GitHub Setup Guide

This guide covers setting up SSH keys, automating the SSH agent, and configuring Git on a fresh Ubuntu installation.

---

## 1. Generate a New SSH Key
Open your terminal and run the following command:

```bash
ssh-keygen -t ed25519 -C "javier.fco.dibo.gomez@gmail.com"

```

* **File location:** Press **Enter** to save to the default (`~/.ssh/id_ed25519`).
* **Passphrase:** Type a password for extra security, or press **Enter** for none.

---

## 2. Start the SSH Agent & Add Key

Ubuntu usually has `ssh-agent` running, but this ensures your key is loaded:

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519

```

---

## 3. Add SSH Key to GitHub

Copy your **public** key to your clipboard:

```bash
cat ~/.ssh/id_ed25519.pub

```

1. Go to **GitHub.com** → **Settings** → **SSH and GPG keys**.
2. Click **New SSH Key**.
3. Paste the text and save.

---

## 4. Automate SSH Agent (No more manual `ssh-add`)

On Ubuntu, you can ensure your key is automatically added upon login by editing your `.bashrc` or using the built-in "Startup Applications".

### The `.bashrc` Method:

Add this snippet to the bottom of your `~/.bashrc` file to ensure the agent is ready whenever you open a terminal:

```bash
# Add to ~/.bashrc
if [ -z "$SSH_AUTH_SOCK" ]; then
   eval "$(ssh-agent -s)"
   ssh-add ~/.ssh/id_ed25519
fi

```

---

## 5. Test the Connection

Run this command to verify GitHub recognizes you:

```bash
ssh -T git@github.com

```

*You should see: "Hi [your-username]! You've successfully authenticated..."*

---

## 6. Global Git Configuration

Set your identity for commits:

```bash
git config --global user.name "Your Name"
git config --global user.email "your_email@example.com"
git config --global init.defaultBranch main

```

## 7. Troubleshooting Permissions

If SSH complains about permissions, ensure only your user can read the keys:

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub

```