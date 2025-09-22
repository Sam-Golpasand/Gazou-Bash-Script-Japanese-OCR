#!/bin/bash
# Gazou screenshot OCR script for GNOME dual monitors

# Create a temporary file
tmpfile=$(mktemp /tmp/shot.XXXXXX.png)

# Take a screenshot of a selected area
gnome-screenshot -a -f "$tmpfile"

# Preprocess the image: grayscale + upscale for better OCR
magick "$tmpfile" -colorspace Gray -resize 200% "$tmpfile"

# Run gazou OCR (Japanese) and copy result to clipboard
gazou -l jpn "$tmpfile" | wl-copy

# Clean up temporary file
rm -f "$tmpfile"

