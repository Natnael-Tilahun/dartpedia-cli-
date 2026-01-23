# Dartpedia 🎯

A sleek, modular Dart workspace for interacting with Wikipedia directly from your terminal. Built with a custom command runner and deep ANSI color support.

## 🏗 Project Structure

This project is organized as a Dart workspace with three main components:

- **`cli/`**: The main entry point. A powerful command-line interface for searching and reading Wikipedia articles.
- **`wikipedia/`**: A robust library that handles all API interactions with Wikipedia, including search, summaries, and full article retrieval.
- **`command_runner/`**: A lightweight, flexible library for building CLI applications with support for commands, flags, and elegant ANSI color rendering.

---

## 🚀 Getting Started

### Prerequisites

- [Dart SDK](https://dart.dev/get-dart) (^3.8.1)

### Installation

Clone the repository and fetch dependencies:

```bash
git clone https://github.com/Natnael-Tilahun/dartpedia-cli-.git
cd dartpedia
dart pub get
```

---

## 🛠 Usage

You can run the CLI tool using `dart run cli`.

### Commands

#### 1. Search Articles

Search for Wikipedia articles matching a term.

```bash
dart run cli search "Dart programming"
```

**Flags:**

- `--im-feeling-lucky`: Displays the summary of the top result immediately.

Example with lucky flag:

```bash
dart run cli search "SpaceX" --im-feeling-lucky
```

#### 2. Get Full Article

Retrieve the full text of a specific article.

```bash
dart run cli article "Computer_science"
```

_Note: If no argument is provided, it defaults to "cat"._

#### 3. Help

Display available commands and their options.

```bash
dart run cli help
# For detailed options per command
dart run cli help --verbose
```

---

## 🎨 Features

- **Rich ANSI Colors**: Custom RGB color support for a premium terminal experience.
- **Modular Design**: Clean separation between the CLI logic, API client, and command infrastructure.
- **Async First**: Fully asynchronous execution for smooth interactions.
- **File Logging**: Integrated error logging to keep your terminal clean while capturing debug info.

---

## 🧪 Testing

The project includes unit tests for both the Wikipedia API client and the Command Runner.

To run all tests across the workspace:

```bash
dart test
```

---

## 📜 License

This project is open source. See the individual package directories for more details.
