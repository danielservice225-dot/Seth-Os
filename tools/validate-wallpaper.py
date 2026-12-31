#!/usr/bin/env python3
"""Validate a downloaded JPEG wallpaper and enforce a minimum pixel size."""
from __future__ import annotations

import os
import sys

SOF_MARKERS = {
    0xC0, 0xC1, 0xC2, 0xC3, 0xC5, 0xC6, 0xC7,
    0xC9, 0xCA, 0xCB, 0xCD, 0xCE, 0xCF,
}
STANDALONE_MARKERS = {0xD8, 0xD9, 0x01, *range(0xD0, 0xD8)}


def jpeg_dimensions(path: str) -> tuple[int, int]:
    with open(path, "rb") as stream:
        if stream.read(2) != bytes((255, 216)):
            raise ValueError("file is not a JPEG")
        while True:
            byte = stream.read(1)
            if not byte:
                break
            if byte != bytes((255,)):
                continue
            marker_byte = stream.read(1)
            while marker_byte == bytes((255,)):
                marker_byte = stream.read(1)
            if not marker_byte:
                break
            marker = marker_byte[0]
            if marker in STANDALONE_MARKERS:
                continue
            raw_length = stream.read(2)
            if len(raw_length) != 2:
                break
            segment_length = int.from_bytes(raw_length, "big")
            if segment_length < 2:
                raise ValueError("invalid JPEG segment length")
            if marker in SOF_MARKERS:
                frame = stream.read(5)
                if len(frame) != 5:
                    break
                height = int.from_bytes(frame[1:3], "big")
                width = int.from_bytes(frame[3:5], "big")
                return width, height
            stream.seek(segment_length - 2, os.SEEK_CUR)
    raise ValueError("JPEG frame dimensions were not found")


def main() -> int:
    if len(sys.argv) != 4:
        print("Usage: validate-wallpaper.py IMAGE MIN_WIDTH MIN_HEIGHT", file=sys.stderr)
        return 2
    path, min_width_text, min_height_text = sys.argv[1:]
    min_width, min_height = int(min_width_text), int(min_height_text)
    if os.path.getsize(path) < 500_000:
        raise SystemExit("SETH-OS wallpaper download is unexpectedly small.")
    width, height = jpeg_dimensions(path)
    if width < min_width or height < min_height:
        raise SystemExit(
            f"SETH-OS wallpaper must be at least {min_width}x{min_height}; got {width}x{height}."
        )
    print(f"SETH-OS wallpaper validated: {width}x{height}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
