# LogPeek Tool

A simple Linux CLI tool to extract lines around a pattern match from logs or configuration files.

## Features
- Search patterns in files
- Show context (before/after lines)
- Saves output automatically
- Simple CLI arguments

## Usage
```bash
./logpeek.sh -f file.txt -p "pattern" -b 5 -a 2
