# GitHub Push Fix Guide

## Problem
Permission denied error aa raha hai kyunki Windows Credential Manager mein purani credentials (InzaSanam08) cache ho gayi hain.

## Solution

### Option 1: Clear Cached Credentials (Recommended)

1. **Windows Credential Manager se credentials delete karein:**
   - Windows Key + R press karein
   - `control /name Microsoft.CredentialManager` type karein
   - "Windows Credentials" tab select karein
   - `git:https://github.com` wali entry find karein
   - Usse expand karein aur "Remove" click karein

2. **Ya PowerShell se directly delete karein:**
   ```powershell
   cmdkey /delete:LegacyGeneric:target=git:https://github.com
   ```

3. **Phir push karein:**
   ```bash
   git push --set-upstream origin main
   ```
   - Jab prompt aaye, apna GitHub username aur password/token enter karein

### Option 2: Use Personal Access Token (More Secure)

1. **GitHub par Personal Access Token banayein:**
   - GitHub.com → Settings → Developer settings → Personal access tokens → Tokens (classic)
   - "Generate new token" click karein
   - "repo" permission select karein
   - Token copy kar lein

2. **Remote URL update karein:**
   ```bash
   git remote set-url origin https://HaseebAhmed08@github.com/HaseebAhmed08/Ai_Calculator_App.git
   ```

3. **Push karein:**
   ```bash
   git push --set-upstream origin main
   ```
   - Password ki jagah token paste karein

### Option 3: Use SSH (Most Secure)

1. **SSH key generate karein (agar nahi hai):**
   ```bash
   ssh-keygen -t ed25519 -C "haseebahmedabro3@gmail.com"
   ```

2. **SSH key GitHub par add karein:**
   - `cat ~/.ssh/id_ed25519.pub` se public key copy karein
   - GitHub → Settings → SSH and GPG keys → New SSH key

3. **Remote URL change karein:**
   ```bash
   git remote set-url origin git@github.com:HaseebAhmed08/Ai_Calculator_App.git
   ```

4. **Push karein:**
   ```bash
   git push --set-upstream origin main
   ```

## Quick Fix Command

Agar aap quickly fix karna chahte hain, ye command run karein:

```powershell
cmdkey /delete:LegacyGeneric:target=git:https://github.com
git push --set-upstream origin main
```

Phir jab prompt aaye, apna correct GitHub credentials enter karein.

