#!/bin/bash

# Script to compile both LaTeX documents with proper settings
# This script ensures documents compile correctly with minted package

# Set the working directory to the project root
cd "$(dirname "$0")/.."

echo "Compiling LaTeX documents with shell-escape..."

# Function to compile a simple LaTeX document (no bibliography)
compile_simple_document() {
    local doc_name="$1"
    echo "Compiling $doc_name..."
    
    # Create build directory if it doesn't exist
    mkdir -p build
    
    # Compilation - change to src directory for proper relative paths
    cd src
    pdflatex -interaction=nonstopmode -output-directory=../build "$doc_name.tex"
    cd ..
    
    # Check if the compilation was successful
    if [ $? -eq 0 ]; then
        # Copy final PDF to output directory
        mkdir -p output
        cp "build/$doc_name.pdf" "output/$doc_name.pdf"
        echo "Compilation of $doc_name completed successfully! PDF generated: output/$doc_name.pdf"
    else
        echo "Compilation of $doc_name failed. Check the log file in build/ directory for errors."
        exit 1
    fi
}

# Function to compile a LaTeX document
compile_document() {
    local doc_name="$1"
    local src_path="src/$doc_name.tex"
    echo "Compiling $doc_name..."
    
    # Create build directory if it doesn't exist
    mkdir -p build
    
    # First compilation - change to src directory for proper relative paths
    cd src
    pdflatex -shell-escape -interaction=nonstopmode -output-directory=../build "$doc_name.tex"
    cd ..
    
    # Check if the first compilation was successful
    if [ $? -eq 0 ]; then
        echo "First compilation of $doc_name successful. Processing bibliography..."
        
        # Run biber for bibliography in build directory
        cd build
        biber "$doc_name"
        cd ..
        
        echo "Running second compilation to resolve cross-references..."
        # Second compilation to resolve cross-references
        cd src
        pdflatex -shell-escape -interaction=nonstopmode -output-directory=../build "$doc_name.tex"
        cd ..
        
        if [ $? -eq 0 ]; then
            # Copy final PDF to output directory
            mkdir -p output
            cp "build/$doc_name.pdf" "output/$doc_name.pdf"
            echo "Compilation of $doc_name completed successfully! PDF generated: output/$doc_name.pdf"
        else
            echo "Second compilation of $doc_name failed. Check the log file in build/ directory for errors."
            exit 1
        fi
    else
        echo "First compilation of $doc_name failed. Check the log file in build/ directory for errors."
        exit 1
    fi
}

# Compile cover page
compile_simple_document "cover"

# Compile main document
compile_document "main2"

# Compile slides
compile_document "slides"

echo "All documents compiled successfully!"
