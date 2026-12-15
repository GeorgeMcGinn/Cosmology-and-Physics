# Makefile for star_apparent_magnitude.c and test_calculations.c

CC = gcc
CFLAGS = -Wall -Wextra -O2
LDFLAGS = -lm

# Executables
MAIN_TARGET = star_magnitude
TEST_TARGET = test_calculations

# Source files
MAIN_SOURCE = star_apparent_magnitude.c
TEST_SOURCE = test_calculations.c

# Default target
all: $(MAIN_TARGET) $(TEST_TARGET)

# Build the main program
$(MAIN_TARGET): $(MAIN_SOURCE)
	$(CC) $(CFLAGS) -o $(MAIN_TARGET) $(MAIN_SOURCE) $(LDFLAGS)

# Build the test program
$(TEST_TARGET): $(TEST_SOURCE)
	$(CC) $(CFLAGS) -o $(TEST_TARGET) $(TEST_SOURCE) $(LDFLAGS)

# Run the main program with default values
run: $(MAIN_TARGET)
	./$(MAIN_TARGET)

# Run the test suite
test: $(TEST_TARGET)
	@echo "Running C tests..."
	@./$(TEST_TARGET)
	@echo
	@echo "Running Python tests..."
	@python3 test_calculations.py

# Run only C tests
test-c: $(TEST_TARGET)
	./$(TEST_TARGET)

# Run only Python tests
test-py:
	python3 test_calculations.py

# Run some example calculations
examples: $(MAIN_TARGET)
	@echo "=== Example 1: Default (Sun at 90 light years) ==="
	@./$(MAIN_TARGET)
	@echo "\n=== Example 2: Bright star at 50 light years ==="
	@./$(MAIN_TARGET) -d 50 -m 1.0
	@echo "\n=== Example 3: Faint star at 200 light years ==="
	@./$(MAIN_TARGET) -d 200 -m 8.0

# Clean build artifacts
clean:
	rm -f $(MAIN_TARGET) $(TEST_TARGET)

# Help
help:
	@echo "Available targets:"
	@echo "  all      - Build both main program and tests (default)"
	@echo "  run      - Build and run the main program with default values"
	@echo "  test     - Build and run all tests (C and Python)"
	@echo "  test-c   - Run only C tests"
	@echo "  test-py  - Run only Python tests"
	@echo "  examples - Build and run several example calculations"
	@echo "  clean    - Remove compiled files"
	@echo "  help     - Show this help message"

.PHONY: all run test test-c test-py examples clean help