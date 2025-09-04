# Project Overview

## LaTeX Physics Project - Biot-Savart Law

### Project Refactoring Summary

This project has been refactored to follow global standards for academic LaTeX projects. The new structure provides better organization, maintainability, and follows industry best practices.

### Before Refactoring
- All files were in the root directory
- Mixed source files, assets, and build artifacts
- No clear separation of concerns
- Difficult to maintain and version control

### After Refactoring
- Clean separation of source files, assets, build artifacts, and outputs
- Follows standard directory conventions
- Automated build system with multiple options
- Version control friendly with proper .gitignore
- Comprehensive documentation

### Key Improvements

1. **Directory Structure**: Organized into logical directories (`src/`, `assets/`, `build/`, `output/`, etc.)
2. **Build Automation**: Multiple build options (shell script, Makefile)
3. **Asset Management**: Images, bibliographies, and styles properly organized
4. **Build Artifacts**: Separated from source and output files
5. **Documentation**: Comprehensive README and project documentation
6. **Version Control**: Proper .gitignore for LaTeX projects

### Build System

The project now supports multiple build methods:
- `./build.sh` - Simple shell script execution
- `make` or `make all` - Using Makefile
- `./scripts/compile.sh` - Direct script execution
- Manual compilation - Using documented commands

### File Organization

- **Source Files**: All `.tex` files in `src/` directory
- **Assets**: Images in `assets/images/`, bibliography in `assets/bibliography/`, styles in `assets/styles/`
- **Build Artifacts**: Temporary files in `build/` directory
- **Final Output**: PDF files in `output/` directory
- **Scripts**: Build automation in `scripts/` directory
- **Documentation**: Project docs in `docs/` directory

### Benefits

1. **Maintainability**: Clear separation makes the project easier to understand and modify
2. **Collaboration**: Standard structure familiar to LaTeX developers
3. **Version Control**: Clean separation of source and generated files
4. **Automation**: Multiple build options for different workflows
5. **Scalability**: Structure supports project growth and additional documents

### Usage

For new users:
```bash
git clone <repository>
cd btlvl1
./build.sh
```

For development:
```bash
make clean    # Clean build artifacts
make          # Build all documents
make main     # Build main document only
make slides   # Build slides only
```

This refactoring transforms the project from a collection of files into a professional, maintainable LaTeX project structure.
