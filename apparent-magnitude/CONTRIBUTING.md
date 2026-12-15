# Contributing to Star Apparent Magnitude Calculator

Thank you for your interest in contributing! This project welcomes contributions from astronomers, programmers, and Star Trek fans alike.

## How to Contribute

### 🐛 Reporting Issues
- Check if the issue already exists
- Include your operating system and compiler/interpreter version
- Provide example inputs that reproduce the issue
- Include the expected vs actual output

### 🚀 Suggesting Enhancements
- New features for the calculator
- Additional astronomical calculations
- More Star Trek examples
- Documentation improvements

### 📝 Submitting Code

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Test all three versions (Python, C, QB64) if possible
5. Commit your changes (`git commit -m 'Add amazing feature'`)
6. Push to the branch (`git push origin feature/amazing-feature`)
7. Open a Pull Request

### 💻 Code Standards

#### Python
- Follow PEP 8 style guide
- Include docstrings for functions
- Add type hints where appropriate

#### C
- Use consistent indentation (4 spaces)
- Comment complex calculations
- Follow C99 or later standards

#### QB64
- Use meaningful variable names
- Include comments for each subroutine
- Test on QB64 Phoenix Edition

### 📖 Documentation
- Update README.md if adding new features
- Include examples in docstrings/comments
- Verify all mathematical formulas

### 🧪 Testing
Before submitting, test your changes:

```bash
# Python
python3 apparentMagnitude.py
python3 apparentMagnitude.py -d 16 -m 4.4

# C
make clean && make
./star_magnitude
./star_magnitude -d 16 -m 4.4

# QB64
qb64 -x apparentMagnitude.bas -o apparentMagnitude
./apparentMagnitude
./apparentMagnitude 16 4.4
```

## Areas for Contribution

- [ ] Add more astronomical calculations (luminosity, distance modulus, etc.)
- [ ] Create a GUI version
- [ ] Add database of known stars and their properties
- [ ] Implement other Star Trek stellar references
- [ ] Add unit tests
- [ ] Create web version (JavaScript)
- [ ] Add visualization of magnitude scale
- [ ] Support for multiple star systems

## Questions?

Feel free to open an issue for discussion or clarification.

Live long and prosper! 🖖

<div style="text-align: center">⁂</div>