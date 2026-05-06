# 📱 Termux Setup — Karl-Simon

Personligt setup-script för snabb återställning av Termux på rootad Android.  
Kör en gång på färsk install och allt är uppe på några minuter.

---

## ⚡ Snabbstart

```bash
pkg install git curl
git clone https://github.com/Haxxsimd/my-first-project.git
bash my-first-project/setup.sh
```

---

## 📦 Vad installeras

### Shell
- `zsh` med autosuggestions och syntax-highlighting
- Ingen oh-my-zsh — lättare och stabilare
- Anpassad prompt med färger
- Delad historylogg mellan sessioner

### Basverktyg
- `tmux` — multiplexer, kör flera terminaler i en
- `git`, `curl`, `wget`, `nano`, `openssh`

### Utveckling
- `python` + `pip`
- `nodejs`
- `clang` + `cmake` + `make`

### Android
- `android-tools` — adb och fastboot
- `termux-api` — integration med Android-systemet
- `tsu` — sudo för rootad Termux (kräver Magisk)

### Repon
- `tur-repo` — community-paket utöver standard

---

## 🔑 SSH

Scriptet genererar automatiskt en `ed25519`-nyckel om ingen finns.  
Nyckeln sparas i `~/.ssh/id_ed25519`.

Kopiera den publika nyckeln till andra enheter med:
```bash
cat ~/.ssh/id_ed25519.pub
```

---

## 🛠 PATH & ADB

`.zshrc` sätter upp PATH korrekt så `adb`, `fastboot` och andra verktyg  
fungerar från valfri katalog utan extra konfiguration.

---

## 📁 Struktur

```
my-first-project/
├── setup.sh       # Huvudscript
└── README.md      # Den här filen
```

---

## 📝 Efter installation

```bash
exec zsh          # Aktivera zsh direkt utan omstart
update            # Alias för pkg update && pkg upgrade
```

---

## ⚠️ Krav

- Termux från **F-Droid** (inte Google Play)
- Termux:API-appen installerad från F-Droid
- Magisk installerat för root/tsu-funktionalitet
