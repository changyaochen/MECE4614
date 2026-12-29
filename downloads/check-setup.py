"""Verify the Python environment before connecting a camera."""

import sys
from pathlib import Path

import cv2
import matplotlib
import numpy as np
import ultralytics
from ultralytics import YOLO


def main():
    print(f"Python {sys.version.split()[0]} ({sys.executable})")
    print(f"OpenCV {cv2.__version__}")
    print(f"NumPy {np.__version__}")
    print(f"Matplotlib {matplotlib.__version__}")
    print(f"Ultralytics {ultralytics.__version__} ({YOLO.__name__} available)")

    if not cv2.videoio_registry.hasBackend(cv2.CAP_FFMPEG):
        raise RuntimeError("OpenCV's FFmpeg video backend is unavailable.")

    sample = Path(__file__).with_name("course-washers.png")
    # Let Python handle paths with non-ASCII characters on Windows.
    try:
        data = np.frombuffer(sample.read_bytes(), dtype=np.uint8)
    except OSError as error:
        raise RuntimeError(f"Cannot read {sample.name}. Rerun the course installer.") from error
    image = cv2.imdecode(data, cv2.IMREAD_UNCHANGED) if data.size else None
    if image is None or image.shape != (360, 640) or not np.array_equal(np.unique(image), [0, 255]):
        raise RuntimeError(f"Invalid sample image {sample.name}. Rerun the course installer.")
    print(f"Read {sample.name} ({image.shape[1]} x {image.shape[0]} pixels).")

    # Check lossless PNG encoding without writing a file in the student's folder.
    success, encoded = cv2.imencode(".png", image)
    if not success:
        raise RuntimeError("OpenCV could not encode a PNG image.")
    decoded = cv2.imdecode(encoded, cv2.IMREAD_UNCHANGED)
    if not np.array_equal(image, decoded):
        raise RuntimeError("The decoded PNG differs from the input image.")

    print("Setup passed: FFmpeg is available and PNG encoding/decoding works.")


if __name__ == "__main__":
    main()
