# Makefile for LaTeX Physics Project

# Variables
BUILD_DIR = build
OUTPUT_DIR = output
SRC_DIR = src
SCRIPTS_DIR = scripts

# Default target
all: main slides

# Build main document
main: $(OUTPUT_DIR)/main2.pdf

# Build slides
slides: $(OUTPUT_DIR)/slides.pdf

# Build both documents
$(OUTPUT_DIR)/main2.pdf $(OUTPUT_DIR)/slides.pdf:
	@echo "Building LaTeX documents..."
	@chmod +x $(SCRIPTS_DIR)/compile.sh
	@./$(SCRIPTS_DIR)/compile.sh

# Clean build artifacts
clean:
	@echo "Cleaning build artifacts..."
	@rm -rf $(BUILD_DIR)/*
	@echo "Build directory cleaned."

# Clean everything including output
clean-all: clean
	@echo "Cleaning output files..."
	@rm -f $(OUTPUT_DIR)/*.pdf
	@echo "All generated files cleaned."

# Create directories if they don't exist
setup:
	@mkdir -p $(BUILD_DIR) $(OUTPUT_DIR)
	@echo "Project directories created."

# Help target
help:
	@echo "Available targets:"
	@echo "  all       - Build both main document and slides (default)"
	@echo "  main      - Build main document only"
	@echo "  slides    - Build slides only"
	@echo "  clean     - Clean build artifacts"
	@echo "  clean-all - Clean build artifacts and output files"
	@echo "  setup     - Create necessary directories"
	@echo "  help      - Show this help message"

# Phony targets
.PHONY: all main slides clean clean-all setup help
