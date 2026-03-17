# Fabric Minecraft Server (Lifesteal + Simple Voice Chat)

This workspace scaffolds a **Fabric** Minecraft server configured to run with:

- **Lifesteal** (PvP-style lifesteal mechanics)
- **Simple Voice Chat** (in-game voice chat)

> ⚠️ This repo does not include the mod JARs (due to redistribution/licensing). Instead it provides a setup script that downloads the required files.

---

## ✅ Quick Setup (Linux)

> **Prerequisite:** Install Java 17 or newer (required to run Fabric).

1. Open a terminal in this folder.
2. Make the scripts executable:

```sh
chmod +x ./setup.sh ./start.sh
```

3. Run the setup script (downloads Fabric + mods + sets up server):

```sh
./setup.sh
```

4. Start the server:

```sh
./start.sh
```

---

## 🔧 What this does

- Downloads the Fabric server installer
- Installs Fabric server for Minecraft (`MC_VERSION`)
- Downloads the following mods into `mods/`:
  - `fabric-api`
  - `lifesteal`
  - `simple-voice-chat`

---

## 📌 Customizing Versions

By default, this setup is configured for **Minecraft 1.21.11** with:

- **Fabric loader:** `0.18.4`
- **Fabric API:** `0.141.3+1.21.11` (downloaded using URL encoding for `+`)
- **LifeSteal:** `2.0.0` (Modrinth)
- **Simple Voice Chat:** `2.6.12+26.1-pre-2` (Modrinth, Fabric 1.21.11)

Edit `setup.sh` and update the variables below if you want to use different versions. Note that the script downloads the mod JARs from hardcoded Modrinth URLs, so changing versions may require updating those URLs as well.

---

## 🗂️ Important Folders

- `mods/` — where mod JARs are stored
- `config/` — where most mods will store config files once the server runs

---

## ⚠️ Notes

- Voice chat mods typically require **a matching client mod** installed in the players’ Minecraft client.
- Lifesteal is server-side only; clients do not need to install it to join.

Enjoy your server! 🎮
