# Makefile for afm

BINARY_NAME := afm
SOURCE := main.swift
INSTALL_PATH := $(HOME)/.local/bin
SWIFTC := xcrun swiftc
SDK := $(shell xcrun --show-sdk-path)
SWIFTFLAGS := -parse-as-library -sdk $(SDK) -target arm64-apple-macos26.0

.PHONY: all build install clean test help

all: build

# Build the binary
build:
	@echo "Building $(BINARY_NAME)..."
	$(SWIFTC) $(SWIFTFLAGS) -o $(BINARY_NAME) $(SOURCE)
	@echo "Build complete: ./$(BINARY_NAME)"

# Install to ~/.local/bin
install: build
	@echo "Installing $(BINARY_NAME) to $(INSTALL_PATH)..."
	@mkdir -p $(INSTALL_PATH)
	@cp $(BINARY_NAME) $(INSTALL_PATH)/
	@chmod +x $(INSTALL_PATH)/$(BINARY_NAME)
	@echo "Installed to $(INSTALL_PATH)/$(BINARY_NAME)"
	@echo "Make sure $(INSTALL_PATH) is in your PATH"

# Clean build artifacts
clean:
	@echo "Cleaning..."
	@rm -f $(BINARY_NAME)
	@echo "Clean complete"

# Uninstall from ~/.local/bin
uninstall:
	@echo "Uninstalling $(BINARY_NAME) from $(INSTALL_PATH)..."
	@rm -f $(INSTALL_PATH)/$(BINARY_NAME)
	@echo "Uninstalled"

# Quick test
test: build
	@echo "Testing $(BINARY_NAME)..."
	@echo "What is 2+2?" | ./$(BINARY_NAME)

# Show help
help:
	@echo "Available targets:"
	@echo "  make build     - Build the binary (default)"
	@echo "  make install   - Build and install to ~/.local/bin"
	@echo "  make clean     - Remove build artifacts"
	@echo "  make uninstall - Remove from ~/.local/bin"
	@echo "  make test      - Build and run a quick test"
	@echo "  make help      - Show this help message"
