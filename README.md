
# 🎓 UPV Coursework & Educational Resources

This repository is a central collection of my university coursework, practical labs, and problem solutions at Universitat Politècnica de València (UPV). Created as part of the pioneering Artificial Intelligence degree cohort, it is designed to serve as an open educational resource to help future students reinforce their learning and practice their coding skills.

---

## 🐍 Python Environment & Package Management

Each subject has its own independent Python virtual environment and `requirements.txt` file. This keeps dependencies isolated and prevents conflicts between different subjects.

To simplify dependency management, this repository includes automated installation scripts for **Linux/macOS (Bash)** and **Windows (PowerShell)**.

### ⚙️ How to use

The installation scripts automatically detect the nearest virtual environment (`venv` or `.venv`) by searching upwards from your current working directory.

They automatically:

1. Detect the virtual environment associated with the current subject.
2. Install the requested packages into that environment.
3. Automatically update the corresponding `requirements.txt` file.
4. Leave all other subjects and their requirements untouched.

**No need to manually activate the virtual environment!** The scripts automatically find and use the correct Python interpreter.

### 🐧 Linux / macOS (Bash)

First, make the installation script executable (only required once):

```bash
chmod +x install.sh
```

Navigate to the subject directory where you want to install a package:

```bash
cd APA
```

Install one or multiple packages:

```bash
../install.sh pandas
```

```bash
../install.sh numpy matplotlib seaborn
```

The script will automatically install the packages in `APA/venv/` and update `APA/requirements.txt`.

### 🪟 Windows (PowerShell)

Navigate to the subject directory:

```powershell
cd APA
```

Install one or multiple packages:

```powershell
..\install.ps1 pandas
```

```powershell
..\install.ps1 numpy matplotlib seaborn
```

If PowerShell prevents script execution, allow scripts for the current session:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

The script will automatically install the packages in the corresponding virtual environment and update its `requirements.txt`.

### 📂 Installing from subdirectories

You can also execute the installation scripts from deeper directories within a subject.

For example, if you are working inside `APA/Practices/Pr1/`:

**Linux / macOS:**

```bash
../../../install.sh requests
```

**Windows (PowerShell):**

```powershell
..\..\..\install.ps1 requests
```

The script automatically searches upwards until it finds the nearest virtual environment and updates only the corresponding `requirements.txt`.

### 🔄 Recreating an environment

If you clone the repository or need to recreate a subject's environment, you can install all its dependencies using its `requirements.txt`.

**Linux / macOS:**

```bash
APA/venv/bin/python -m pip install -r APA/requirements.txt
```

**Windows (PowerShell):**

```powershell
APA\venv\Scripts\python.exe -m pip install -r APA\requirements.txt
```

> **Note:** The installation scripts use `pip freeze` to capture all installed packages and their exact versions, including transitive dependencies. The `requirements.txt` file is updated only after a successful installation.

---

## 🤝 Want to Contribute?

If you would like to contribute, feel free to open a pull request or contact me directly, and I will be happy to review it!

---

> “My greatest contribution is not what I know, but what I make accessible to others.”
>
> *Maintained with ❤️ by Aleksey.*

