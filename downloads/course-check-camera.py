"""Course-managed camera check. Setup replaces this file when it runs.

Save one image from a webcam index, video file, or camera stream.
"""

import argparse
from pathlib import Path

import cv2


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", help="Webcam index, video file, or stream address")
    parser.add_argument("output", type=Path, help="Path for the output PNG")
    args = parser.parse_args()

    if args.output.suffix.lower() != ".png":
        parser.error("the output filename must end in .png")

    source = int(args.source) if args.source.isdecimal() else args.source
    capture = cv2.VideoCapture(source)
    try:
        if not capture.isOpened():
            parser.exit(1, "Could not open the camera or video source.\n")
        success, frame = capture.read()
        if not success or frame is None:
            parser.exit(1, "The source opened but did not return an image.\n")
    finally:
        capture.release()

    if not cv2.imwrite(str(args.output), frame):
        parser.exit(1, "Could not save the image. Check the output directory.\n")
    print(f"Saved {args.output} ({frame.shape[1]} × {frame.shape[0]} pixels).")


if __name__ == "__main__":
    main()
