# Makefile for star_apparent_magnitude.c

CC = gcc
CFLAGS = -Wall -Wextra -O2
LDFLAGS = -lm
TARGET = apparentMagnitude
SOURCE = apparentMagnitude.c

# Default target
all: $(TARGET)

# Build the program
$(TARGET): $(SOURCE)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCE) $(LDFLAGS)

# Run with default values
run: $(TARGET)
	./$(TARGET)

# Run some example calculations
examples: $(TARGET)
	@echo "=== Example 1: Default (Sun at 90 light years) ==="
	@./$(TARGET)
	@echo "\n=== Example 2: Bright star at 50 light years ==="
	@./$(TARGET) -d 50 -m 1.0
	@echo "\n=== Example 3: Faint star at 200 light years ==="
	@./$(TARGET) -d 200 -m 8.0

# Clean build artifacts
clean:
	rm -f $(TARGET)

# Help
help:
	@echo "Available targets:"
	@echo "  all      - Build the program (default)"
	@echo "  run      - Build and run with default values"
	@echo "  examples - Build and run several example calculations"
	@echo "  clean    - Remove compiled files"
	@echo "  help     - Show this help message"

.PHONY: all run examples clean help