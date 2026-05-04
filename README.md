# 🔍 LogPeek

> Lightweight and powerful CLI tool for searching logs and files with contextual output (before/after matching lines).

---

## 🚀 Overview

**LogPeek** is a Bash-based command-line tool designed for fast and efficient log analysis. It helps you quickly locate patterns in files and view surrounding context, making it especially useful for:

* 🛡️ Cybersecurity investigations
* 🔍 Incident response & log analysis
* 🧪 Debugging large log files
* ⚙️ Configuration file inspection

---

## ✨ Features

* 🔎 Pattern-based file searching
* 📄 Displays context (lines before & after matches)
* ⚡ Fast and lightweight (pure Bash)
* 🧠 Ideal for security and system analysis
* 📝 Automatically logs results for later review
* 🎯 Simple CLI interface

---

## 📦 Installation

Clone the repository:

```bash
git clone git@github.com:cuddiecoder/logpeek.git
cd logpeek
chmod +x logpeek.sh
```

---

## 🧪 Usage

```bash
./logpeek.sh -f <file> -p <pattern> [-b <before>] [-a <after>]
```

---

## ⚙️ Options

| Flag | Description                     |
| ---- | ------------------------------- |
| `-f` | File to search                  |
| `-p` | Pattern to match                |
| `-b` | Lines before match (default: 5) |
| `-a` | Lines after match (default: 0)  |
| `-h` | Show help menu                  |

---

## 🔥 Examples

### 🔹 Basic search

```bash
./logpeek.sh -f examples/demo.txt -p "ERROR"
```

---

### 🔹 Show 5 lines before a match

```bash
./logpeek.sh -f examples/demo.txt -p "Configure output plugins" -b 5
```

---

### 🔹 Show context before and after

```bash
./logpeek.sh -f examples/demo.txt -p "SSH" -b 3 -a 2
```

---

## 📁 Project Structure

```
logpeek/
├── logpeek.sh
├── README.md
├── LICENSE
└── examples/
    └── demo.txt
```

---

## 📸 Sample Output

```
[INFO] Firewall rules loaded
[INFO] Snort IDS starting up...

# Step #6: Configure output plugins
output unified2: filename merged.log
output alert_unified2: filename snort.alert
output log_tcpdump: tcpdump.log
```

---

## 🧠 Use Cases

* 🛡️ Detect suspicious activity in logs
* 🔍 Analyze IDS/IPS outputs (e.g., Snort logs)
* ⚙️ Troubleshoot system errors
* 📊 Extract meaningful patterns from large files

---

## 🛠️ Tech Stack

* Bash
* grep
* coreutils (`head`, `tail`, `nl`)

---

## 🔮 Future Improvements

* [ ] Colored output highlighting
* [ ] Regex support toggle
* [ ] Recursive directory search
* [ ] JSON export for SIEM tools
* [ ] Integration with fuzzy finder (`fzf`)
* [ ] Interactive mode

---

## 🤝 Contributing

Contributions are welcome!

1. Fork the repository
2. Create a new branch (`feature/your-feature`)
3. Commit your changes
4. Push and open a Pull Request

---

## 📜 License

This project is licensed under the MIT License.

---

## 👤 Author

**cuddiecoder**

---

## ⭐ Support

If you find this tool useful, consider giving it a star ⭐ on GitHub:

https://github.com/cuddiecoder/logpeek
