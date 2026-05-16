#!/usr/bin/env python3
import sys
import os
from pathlib import Path

def main():
    if len(sys.argv) < 3:
        print('Usage: extract_pdf.py input.pdf output.txt')
        sys.exit(2)
    infile = sys.argv[1]
    outfile = sys.argv[2]
    try:
        from pdfminer.high_level import extract_text
    except Exception as e:
        print('pdfminer not installed')
        raise

    text = extract_text(infile)
    outdir = os.path.dirname(outfile)
    if outdir:
        Path(outdir).mkdir(parents=True, exist_ok=True)
    with open(outfile, 'w', encoding='utf-8') as f:
        f.write(text)
    print('Wrote', outfile)

if __name__ == '__main__':
    main()
