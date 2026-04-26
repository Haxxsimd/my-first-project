# my-first-project
Termux Setup Mall och GitHub osv.


# 1. Ta bort zsh och alla dess konfigurationsfiler
pkg remove zsh
rm -rf ~/.zsh* ~/.oh-my-zsh

# 2. Ta bort eventuella testpaket du inte behöver (exempel)
# pkg remove nano git vim   # Ta bara bort det du inte vill ha i mallen

# 3. Rensa bash-historiken (så den inte innehåller konstiga kommandon)
history -c
rm ~/.bash_history

# 4. Återställ bashrc till original (om du ändrat det)
cp /data/data/com.termux/files/usr/etc/bash.bashrc ~/.bashrc

# Ge först lagringstillstånd om du inte redan gjort det
termux-setup-storage

# Skapa backup (den här blir mycket mindre nu!)
tar -zcvf /sdcard/Download/termux-clean-backup.tar.gz -C /data/data/com.termux/files ./home ./usr

# Kolla storleken (borde vara under 50 MB om du inte installerat mycket)
ls -lh /sdcard/Download/termux-clean-backup.tar.gz

# Kika innehållet (borde bara visa basics)
tar -tzvf /sdcard/Download/termux-clean-backup.tar.gz | head -20




### 📱 Getting Started on Android
### 1. **Set Up Termux Properly**
- Install **Termux** from F-Droid (not Google Play—it's outdated)

- Install **Termux:Styling** for better terminal experience

- Run these first:
  ```bash
  pkg update && pkg upgrade
  pkg install git curl wget nano
  ```

### 2. **Choose Your Project Type**
Since you're limited to Android, pick projects that work well in Termux:

**✅ Good Starter Projects:**
- **Shell scripts** (bash/sh) - automate Android tasks
- **Python scripts** - data processing, automation, web scraping
- **Node.js/JavaScript** - lightweight backend projects
- **Android automation** - use `adb` commands from Termux scripts
- **Web scrapers/bots** - no heavy dependencies
- **CLI tools** - command-line utilities
- **Documentation projects** - markdown, guides, configs

**❌ Avoid (for now):**
- Large Rust/C++ projects requiring compilation
- Mobile apps (requires Android Studio)
- Projects needing significant compute power

### 3. **Install Development Tools**
```bash
# Python
pkg install python python-pip

# Node.js
pkg install nodejs

# Git (already installed above)
git config --global user.name "YourName"
git config --global user.email "youremail@example.com"

# Text editor
pkg install nano  # or vim if you prefer
```

### 4. **Create Your First GitHub Project**

**On GitHub.com:**
1. Sign in to GitHub
2. Click **+** (top right) → **New repository**
3. Name it something like `my-first-termux-project`
4. Add a README
5. Click **Create repository**

**In Termux:**
```bash
# Clone it
git clone https://github.com/YourUsername/my-first-termux-project.git
cd my-first-termux-project

# Create a file
echo "# My Project" > README.md
nano README.md  # Edit it

# Add and commit
git add .
git commit -m "Initial commit - first project on Termux"
git push
```

### 5. **Project Ideas for Your Situation**

Since you have **rooted + regular Android phones**, consider:

1. **Device Manager Script** - Monitor phone status, battery, storage
   ```bash
   # Check device stats via adb
   adb shell getprop ro.build.version.release  # Android version
   adb shell dumpsys battery  # Battery info
   ```

2. **Network Automation** - Scripts to manage WiFi, hotspot, connectivity

3. **File Organizer** - Script to organize downloads/photos by date

4. **Android Backup Tool** - Automate backup processes

5. **Learning Projects:**
   - Python: Weather app, todo list, note-taking CLI
   - JavaScript: Simple calculator, timer, converter
   - Bash: System monitor, log analyzer

### 6. **Using GitHub Features**

Once you have a repo:
- **README.md** - Explain what your project does
- **Issues** - Track bugs/ideas you want to fix
- **.gitignore** - Exclude unnecessary files
- **Branches** - Create `dev` branch for experimentation
- **Commits** - Make small, meaningful commits with clear messages

### 7. **Recommended Workflow**

```bash
# Create a branch for features
git checkout -b feature/my-new-feature

# Make changes
nano myfile.py
python myfile.py  # Test it

# Commit and push
git add myfile.py
git commit -m "Add feature: description here"
git push origin feature/my-new-feature

# Go to GitHub and create a Pull Request
# Then merge it to main when ready
```

### 8. **Learning Resources**
- **GitHub Guides**: https://guides.github.com/
- **Git in Termux**: `pkg install git-doc` then `man git`
- **Termux Wiki**: https://wiki.termux.com/
- **Markdown**: Learn to write good READMEs

## 💡 Quick Win: Your First Real Project

Start **super simple**:
1. Create a repo: `my-phone-scripts`
2. Add a Python script that does something useful (even just organizing files)
3. Write a good README explaining it
4. Commit and push
5. **Done!** You have a GitHub project

## ⚠️ Limitations to Know

- **No heavy compilation** (Rust, C++, large Java projects)
- **Limited RAM/Storage** for big projects
- **No Docker/containers** (usually)
- **Internet dependency** for package downloads
