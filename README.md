# afm

A simple Swift CLI tool for interacting with Apple's on-device Foundation Models, inspired by Simon Willison's [llm](https://llm.datasette.io/) CLI.

## Requirements

- **macOS 26.0+ (Tahoe)** - Currently in beta
- Apple Silicon Mac (M1 or newer)
- Apple Intelligence enabled
- Xcode 26.0+ installed

> **Important**: The FoundationModels framework requires macOS 26.0 to run. The tool will compile on macOS 15.x with Xcode 26, but won't execute until you upgrade to macOS 26.0.

## Building

Use the Makefile (recommended):

```bash
make
```

The Makefile handles all the necessary SDK and target flags. You can also build manually:

```bash
xcrun swiftc -parse-as-library -sdk $(xcrun --show-sdk-path) -target arm64-apple-macos26.0 -o afm main.swift
```

## Installation

To install the binary to your local bin directory:

```bash
make install
```

This will copy the executable to `~/.local/bin/afm`. Make sure `~/.local/bin` is in your PATH.

## Usage

### Using stdin (pipe):

```bash
echo "Tell me a joke" | ./afm
```

```bash
cat prompt.txt | ./afm
```

### Using command-line arguments:

```bash
./afm "What is the capital of France?"
```

```bash
./afm "Write a haiku about programming"
```

### Options

- `--no-stream`: Disable streaming and wait for the full response

```bash
echo "Count to 10" | ./afm --no-stream
```

## Examples

```bash
# Quick question
./afm "Explain quantum computing in one sentence"

# Multi-line input
cat <<EOF | ./afm
Write a short poem about:
- The ocean
- Sunset
- Peace
EOF

# Using with other tools
pbpaste | ./afm "Summarize this text:" | pbcopy
```

## Troubleshooting

### "Apple Intelligence is not enabled"
Enable Apple Intelligence in System Settings > Apple Intelligence & Siri

### "This device is not capable"
Apple Intelligence requires Apple Silicon (M1 or newer)

### "The model is being downloaded"
The on-device model is currently downloading. Wait for it to complete and try again.

## How it Works

This tool uses Apple's Foundation Models framework to access the on-device ~3B parameter language model that powers Apple Intelligence. The model runs entirely on your device, ensuring privacy and offline functionality.

## License

MIT
