#!/usr/bin/env python3
"""
Build script for Cross Bore CCTV Manual (Typst version)

Compiles Typst source to PDF. Outputs PRINT, DIGITAL, COVER, and PRINTABLES versions.
"""

import argparse
import logging
import platform
import subprocess
import sys
import tarfile
import tempfile
import zipfile
from datetime import datetime
from pathlib import Path
from urllib.request import urlopen

TYPST_VERSION = "0.14.2"

BASE_DIR = Path(__file__).parent
MANUAL_DIR = BASE_DIR / "manual"
DIST_DIR = BASE_DIR / "dist"
TOOLS_DIR = BASE_DIR / "tools" / "typst"

# Entry points for each output type
ENTRY_POINTS = {
    'digital': MANUAL_DIR / "digital.typ",
    'print': MANUAL_DIR / "print.typ",
    'cover': MANUAL_DIR / "cover.typ",
    'printables': MANUAL_DIR / "printables.typ",
}

log = logging.getLogger(__name__)


def setup_logging(quiet=False):
    """Configure logging based on verbosity."""
    level = logging.WARNING if quiet else logging.INFO
    logging.basicConfig(level=level, format='%(message)s')


def get_platform_info():
    """Determine platform and architecture for download."""
    system = platform.system().lower()
    machine = platform.machine().lower()

    # Normalize architecture
    if machine in ('x86_64', 'amd64'):
        arch = 'x86_64'
    elif machine in ('arm64', 'aarch64'):
        arch = 'aarch64'
    elif machine.startswith('armv7'):
        arch = 'armv7'
    else:
        return None, None

    # Build target triple
    if system == 'darwin':
        target = f"{arch}-apple-darwin"
        ext = "tar.xz"
    elif system == 'windows':
        target = f"{arch}-pc-windows-msvc"
        ext = "zip"
    elif system == 'linux':
        if arch == 'armv7':
            target = f"{arch}-unknown-linux-musleabi"
        else:
            target = f"{arch}-unknown-linux-musl"
        ext = "tar.xz"
    else:
        return None, None

    return target, ext


def get_typst_exe_name():
    """Get the typst executable name for this platform."""
    if platform.system().lower() == 'windows':
        return 'typst.exe'
    return 'typst'


def get_installed_typst_version():
    """Get the version of the installed Typst binary, or None if not installed."""
    exe_name = get_typst_exe_name()
    typst_exe = TOOLS_DIR / exe_name

    if not typst_exe.exists():
        return None

    try:
        result = subprocess.run([str(typst_exe), '--version'], capture_output=True, text=True)
        if result.returncode == 0:
            # Parse "typst 0.14.2" -> "0.14.2"
            parts = result.stdout.strip().split()
            if len(parts) >= 2:
                return parts[1]
    except Exception:
        pass

    return None


def download_typst():
    """Download and extract Typst binary."""
    target, ext = get_platform_info()
    if not target:
        log.error(f"Unsupported platform: {platform.system()} {platform.machine()}")
        return None

    exe_name = get_typst_exe_name()
    typst_exe = TOOLS_DIR / exe_name

    filename = f"typst-{target}.{ext}"
    url = f"https://github.com/typst/typst/releases/download/v{TYPST_VERSION}/{filename}"

    log.info(f"Downloading Typst {TYPST_VERSION} for {target}...")
    TOOLS_DIR.mkdir(parents=True, exist_ok=True)

    archive_path = TOOLS_DIR / filename

    try:
        with urlopen(url) as response:
            archive_path.write_bytes(response.read())
    except Exception as e:
        log.error(f"Failed to download Typst: {e}")
        return None

    # Remove existing binary before extraction
    typst_exe.unlink(missing_ok=True)

    log.info("Extracting...")
    try:
        if ext == "zip":
            with zipfile.ZipFile(archive_path, 'r') as zf:
                # Find the exe in the archive
                for name in zf.namelist():
                    if name.endswith(exe_name):
                        # Extract to tools dir
                        zf.extract(name, TOOLS_DIR)
                        extracted = TOOLS_DIR / name
                        if extracted != typst_exe:
                            extracted.replace(typst_exe)
                            # Clean up extracted folder
                            extracted.parent.rmdir()
                        break
        else:
            import lzma
            with lzma.open(archive_path) as xz:
                with tarfile.open(fileobj=xz) as tf:
                    for member in tf.getmembers():
                        if member.name.endswith('typst'):
                            member.name = exe_name
                            tf.extract(member, TOOLS_DIR)
                            break
    except Exception as e:
        log.error(f"Failed to extract Typst: {e}")
        return None
    finally:
        archive_path.unlink(missing_ok=True)

    # Make executable on Unix
    if platform.system().lower() != 'windows':
        typst_exe.chmod(0o755)

    log.info(f"Typst {TYPST_VERSION} installed to {TOOLS_DIR}")
    return str(typst_exe)


def ensure_typst():
    """Ensure correct Typst version is available. Auto-downloads if needed."""
    exe_name = get_typst_exe_name()
    typst_exe = TOOLS_DIR / exe_name

    installed_version = get_installed_typst_version()

    if installed_version == TYPST_VERSION:
        return str(typst_exe)

    if installed_version:
        log.info(f"Typst {installed_version} installed, {TYPST_VERSION} required. Updating...")
    else:
        log.info(f"Typst not found. Installing {TYPST_VERSION}...")

    return download_typst()


def get_version(override=None):
    """Get version from override or derive from git.

    Version format: YYMMDD or YYMMDD-X (where X is a letter for same-day releases)
    Examples: 260118, 260118-a, 260118-b
    """
    if override:
        return override[1:] if override.startswith('v') else override

    try:
        # Match both old format (vYYMM-##) and new format (vYYMMDD or vYYMMDD-X)
        result = subprocess.run(
            ['git', 'describe', '--tags', '--match', 'v[0-9]*', '--abbrev=0'],
            capture_output=True, text=True, cwd=BASE_DIR
        )
        if result.returncode == 0:
            last_tag = result.stdout.strip()
            base_version = last_tag[1:]
            return f'{base_version}-DEV'
    except FileNotFoundError:
        pass

    return datetime.now().strftime('%y%m%d-DEV')


def is_file_locked(filepath):
    """Check if a file is locked by another process (Windows)."""
    if not filepath.exists():
        return False
    try:
        with open(filepath, 'a'):
            return False
    except (IOError, PermissionError):
        return True


def compile_file(typst_path, source_file, output_file, version):
    """Compile a Typst file to PDF."""
    # Check if output file is locked (e.g., open in PDF viewer)
    if is_file_locked(output_file):
        log.error(f"Cannot write to {output_file.name} - file is in use.")
        log.error("Close the PDF viewer and try again.")
        return False

    cmd = [
        typst_path,
        'compile',
        str(source_file),
        str(output_file),
        '--root', str(BASE_DIR),
        '--input', f'version={version}',
    ]

    result = subprocess.run(cmd, capture_output=True, text=True)

    if result.returncode != 0:
        # Check for permission error in output
        if 'permission denied' in result.stderr.lower() or 'being used' in result.stderr.lower():
            log.error(f"Cannot write to {output_file.name} - file is in use.")
            log.error("Close the PDF viewer and try again.")
        else:
            log.error(f"Typst compilation failed:\n{result.stderr}")
        return False

    if result.stderr:
        log.warning(f"Warnings:\n{result.stderr}")

    return True


def count_words():
    """Count words in chapter content (excluding markup)."""
    import re
    chapters_dir = MANUAL_DIR / "chapters"
    total_words = 0

    for typ_file in sorted(chapters_dir.glob("*.typ")):
        content = typ_file.read_text(encoding='utf-8')
        # Remove comments
        content = re.sub(r'//.*$', '', content, flags=re.MULTILINE)
        # Remove function calls like #import, #include, #checkbox(), etc.
        content = re.sub(r'#\w+(?:\[.*?\]|\(.*?\))*', '', content, flags=re.DOTALL)
        # Remove markup symbols
        content = re.sub(r'[=#*_\[\](){}]', ' ', content)
        # Count words
        words = len(content.split())
        total_words += words

    return total_words


def check():
    """Check that all entry points compile without errors. Outputs to temp dir."""
    typst_path = ensure_typst()
    if not typst_path:
        return False

    version = "CHECK"

    with tempfile.TemporaryDirectory() as tmpdir:
        tmpdir = Path(tmpdir)
        for output_type, source_file in ENTRY_POINTS.items():
            output_file = tmpdir / f"{output_type}.pdf"
            if not compile_file(typst_path, source_file, output_file, version):
                return False

    log.info("All files compile successfully.")
    return True


def build(version=None, only=None):
    """Build the manual PDFs."""
    typst_path = ensure_typst()
    if not typst_path:
        return False

    version = get_version(version)
    word_count = count_words()

    DIST_DIR.mkdir(exist_ok=True)

    # Determine which outputs to build
    if only:
        outputs_to_build = [only]
    else:
        outputs_to_build = ['cover', 'print', 'digital', 'printables']

    all_outputs = []

    for output_type in outputs_to_build:
        source_file = ENTRY_POINTS[output_type]
        output_file = DIST_DIR / f"CROSSBORE_CCTV_MANUAL_{version}_{output_type.upper()}.pdf"

        if not compile_file(typst_path, source_file, output_file, version):
            return False
        all_outputs.append(output_file)

    log.info(f"Cross Bore CCTV Manual ({word_count:,} words):")
    for output_file in all_outputs:
        size_kb = output_file.stat().st_size // 1024
        log.info(f"  {output_file.name} ({size_kb} KB)")

    return True


def clean():
    """Remove build artifacts. Returns tuple of (removed, skipped) counts."""
    removed = 0
    skipped = []
    if DIST_DIR.exists():
        for f in DIST_DIR.glob("*.pdf"):
            try:
                f.unlink()
                removed += 1
            except PermissionError:
                skipped.append(f.name)
    return removed, skipped


def main():
    parser = argparse.ArgumentParser(description="Build Cross Bore CCTV Manual (Typst)")
    parser.add_argument('--version', '-v', help='Version string (e.g., 260118)')
    parser.add_argument('--only', choices=['print', 'digital', 'cover', 'printables'], help='Build only one output type')
    parser.add_argument('--check', action='store_true', help='Check compilation only (no output files)')
    parser.add_argument('--clean', action='store_true', help='Clean before building')
    parser.add_argument('--clean-only', action='store_true', help='Clean without building')
    parser.add_argument('--quiet', '-q', action='store_true', help='Suppress output')

    args = parser.parse_args()

    setup_logging(quiet=args.quiet)

    if args.clean_only:
        removed, skipped = clean()
        if removed:
            log.info(f"Cleaned {removed} file(s).")
        if skipped:
            log.warning(f"Could not remove (in use): {', '.join(skipped)}")
        return 0

    if args.check:
        success = check()
        return 0 if success else 1

    if args.clean:
        removed, skipped = clean()
        if removed:
            log.info(f"Cleaned {removed} file(s).")
        if skipped:
            log.warning(f"Could not remove (in use): {', '.join(skipped)}")

    success = build(args.version, args.only)
    return 0 if success else 1


if __name__ == '__main__':
    sys.exit(main())
