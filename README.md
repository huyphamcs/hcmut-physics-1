# Bài Tập Lớn Môn Vật Lý 1

## Mô tả
Đây là báo cáo bài tập lớn môn Vật lý 1 với đề tài "XÁC ĐỊNH TỪ TRƯỜNG CỦA MỘT DÒNG ĐIỆN TRÒN BẰNG ĐỊNH LUẬT BIOT-SAVART".

## Yêu cầu hệ thống
- LaTeX distribution (TeX Live 2023 hoặc cao hơn)
- Python với Pygments package để hỗ trợ syntax highlighting
- Các package LaTeX sau:
  - minted (để hiển thị code)
  - vietnam (hỗ trợ tiếng Việt)
  - tikz (để vẽ biểu đồ)
  - biblatex (để quản lý tài liệu tham khảo)

# LaTeX Physics Project - Biot-Savart Law

This project contains academic documents about the Biot-Savart law for magnetic field calculation, written in Vietnamese.

## Project Structure

```
├── src/                    # LaTeX source files
│   ├── main2.tex          # Main academic report
│   ├── slides.tex         # Presentation slides
│   ├── cover.tex          # Cover page template
│   └── matlab.tex         # MATLAB code sections
├── assets/                 # Project assets
│   ├── images/            # Image files (PNG, JPG)
│   ├── bibliography/      # Bibliography files (.bib)
│   └── styles/            # LaTeX style files (.sty)
├── output/                 # Generated PDF files
├── build/                  # Build artifacts (temporary files)
├── scripts/               # Build and utility scripts
│   └── compile.sh         # Main compilation script
├── docs/                  # Documentation
├── build.sh               # Main build script
├── README.md              # Project documentation
└── .gitignore             # Git ignore rules
```

## Key Files

- `src/main2.tex` - Main academic report (25 pages)
- `src/slides.tex` - Presentation slides (34 pages)  
- `assets/bibliography/main.bib` - Bibliography file
- `assets/styles/mystyle.sty` - Custom LaTeX style definitions
- `output/main2.pdf` - Generated main report
- `output/slides.pdf` - Generated presentation slides

## Compilation Requirements

This project uses the `minted` package for syntax highlighting of MATLAB code, which requires:

1. **pdflatex** with `--shell-escape` flag enabled
2. **Pygments** Python package for syntax highlighting
3. **biber** for bibliography processing

## Quick Compilation

Use the main build script:

```bash
./build.sh
```

This will compile both documents and place the PDFs in the `output/` directory.

## Alternative Compilation

You can also run the compilation script directly:

```bash
./scripts/compile.sh
```

## Manual Compilation

If you prefer manual compilation from the project root:

### For main2.pdf:
```bash
pdflatex -shell-escape -interaction=nonstopmode -output-directory=build src/main2.tex
cd build && biber main2 && cd ..
pdflatex -shell-escape -interaction=nonstopmode -output-directory=build src/main2.tex
cp build/main2.pdf output/
```

### For slides.pdf:
```bash
pdflatex -shell-escape -interaction=nonstopmode -output-directory=build src/slides.tex
cd build && biber slides && cd ..
pdflatex -shell-escape -interaction=nonstopmode -output-directory=build src/slides.tex
cp build/slides.pdf output/
```

## Directory Details

- **`src/`**: Contains all LaTeX source files
- **`assets/`**: Organized by asset type (images, bibliography, styles)
- **`output/`**: Final PDF outputs (version controlled)
- **`build/`**: Temporary build artifacts (excluded from version control)
- **`scripts/`**: Build automation and utility scripts
- **`docs/`**: Additional documentation

## Notes

- The documents include Vietnamese text and mathematical equations
- MATLAB code blocks are syntax-highlighted using the minted package
- Bibliography references may show as undefined if the `.bib` file is not processed
- Page numbering warnings are normal for documents with both roman and arabic numbering
- Some duplicate label warnings in slides are expected due to repeated figures
- Build artifacts are automatically organized in the `build/` directory
- Final PDFs are placed in the `output/` directory for easy access

## Troubleshooting

If you get "minted" errors:
1. Ensure Pygments is installed: `pip install Pygments`
2. Use the `--shell-escape` flag with pdflatex
3. Check that all image files are present in `assets/images/`

If you get path errors:
1. Ensure you're running scripts from the project root directory
2. Check that all asset files are in their proper subdirectories
3. Verify file permissions on scripts: `chmod +x build.sh scripts/compile.sh`

## Output

- `output/main2.pdf` - Academic report about Biot-Savart law
- `output/slides.pdf` - Presentation slides covering the same topic

## Cấu trúc thư mục
- `main2.tex` - File LaTeX chính
- `main.bib` - File tài liệu tham khảo
- `slides.tex` - File presentation
- `cover.tex` - File bìa
- `matlab.tex` - File chứa code Matlab
- `*.png`, `*.jpg` - Các file hình ảnh
- `compile.sh` - Script biên dịch tự động

## Kết quả
Sau khi biên dịch thành công, file `main2.pdf` sẽ được tạo ra với báo cáo hoàn chỉnh.

## Xử lý lỗi
Nếu gặp lỗi khi biên dịch:
1. Kiểm tra xem Pygments đã được cài đặt chưa: `which pygmentize`
2. Đảm bảo đã sử dụng flag `-shell-escape`
3. Kiểm tra log file `main2.log` để tìm thông tin chi tiết về lỗi
