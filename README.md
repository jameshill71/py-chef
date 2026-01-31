# py-chef 🧑‍🍳🐍

A small Bash utility for quickly scaffolding executable Python scripts with a clean boilerplate header.

`py-chef` streamlines the repetitive setup work when starting new Python files by generating a ready-to-run script with a shebang, docstring, and `main()` entry point.

---

## Why This Project Exists

When working primarily in Linux and building CLI tools, repeatedly creating Python files with the same structure becomes friction.

`py-chef` exists to:
- Reduce setup time for small utilities and experiments
- Enforce a consistent, professional Python script structure
- Encourage executable, CLI-first Python development

It reflects a systems-minded workflow where tooling supports velocity without unnecessary complexity.

---

## Features

- Prompts for a script name and safely sanitizes input
- Prevents overwriting existing files
- Generates:
  - Python shebang (`#!/usr/bin/env python3`)
  - Module-level docstring with metadata
  - `main()` function
  - Proper `__name__ == "__main__"` guard
- Automatically makes the file executable (`chmod +x`)

---

## Requirements

- Bash (tested on Linux)
- Python 3 available in `PATH`

No external dependencies.

---

## Installation

Clone the repository:

```bash
git clone https://github.com/your-username/py-chef.git
cd py-chef
