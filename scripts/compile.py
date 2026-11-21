#!/usr/bin/env python3
"""
Compile Typst resume and enforce strict single-page constraint.
Usage:
    python3 scripts/compile.py --data data/tailored_sample.json --out builds/sample.pdf
"""

import argparse
import os
import re
import subprocess
import sys
from pathlib import Path

def get_project_root() -> Path:
    # resume-engine directory is the parent of scripts/
    return Path(__file__).resolve().parent.parent

def check_dependencies():
    res = subprocess.run(["which", "typst"], capture_output=True, text=True)
    if res.returncode != 0:
        print("Error: 'typst' executable not found in PATH.", file=sys.stderr)
        print("Install via: brew install typst", file=sys.stderr)
        sys.exit(1)

def compile_resume(template_path: str, data_path: str, output_path: str) -> bool:
    check_dependencies()
    project_root = get_project_root()
    
    # Resolve paths relative to project root
    abs_template = (project_root / template_path).resolve() if not os.path.isabs(template_path) else Path(template_path)
    abs_data = (project_root / data_path).resolve() if not os.path.isabs(data_path) else Path(data_path)
    abs_out = (project_root / output_path).resolve() if not os.path.isabs(output_path) else Path(output_path)
    
    abs_out.parent.mkdir(parents=True, exist_ok=True)
    
    # Path relative to project root for Typst root resolution
    try:
        rel_data_from_root = "/" + str(abs_data.relative_to(project_root)).replace("\\", "/")
    except ValueError:
        rel_data_from_root = str(abs_data)
        
    cmd = [
        "typst",
        "compile",
        "--root", str(project_root),
        "--input", f"data={rel_data_from_root}",
        str(abs_template),
        str(abs_out),
    ]
    
    print(f"Compiling {abs_template.name} with data={rel_data_from_root} -> {abs_out.name}...")
    result = subprocess.run(cmd, capture_output=True, text=True)
    if result.returncode != 0:
        print(f"Typst compilation error:\n{result.stderr}", file=sys.stderr)
        return False
        
    if result.stderr.strip():
        # Print warnings if any
        print(f"Typst warnings:\n{result.stderr.strip()}", file=sys.stderr)
        
    # Count /Type /Page in PDF binary
    with open(abs_out, "rb") as f:
        pages = len(re.findall(rb"/Type\s*/Page\b", f.read()))
        
    if pages == 1:
        print(f"✓ Success: Exactly 1 page A4 generated at {abs_out}")
        return True
    else:
        print(f"❌ PAGE OVERFLOW: Generated document has {pages} pages (must be strictly 1).", file=sys.stderr)
        return False

def main():
    parser = argparse.ArgumentParser(description="Compile and verify single-page resume")
    parser.add_argument("--template", default="templates/resume.typ", help="Path to Typst template")
    parser.add_argument("--data", required=True, help="Path to tailored JSON data")
    parser.add_argument("--out", required=True, help="Path to output PDF")
    args = parser.parse_args()
    
    success = compile_resume(args.template, args.data, args.out)
    if not success:
        sys.exit(2)

if __name__ == "__main__":
    main()
