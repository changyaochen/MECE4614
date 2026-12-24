"""Verify the Python environment before connecting a camera."""

import sys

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

    image = np.zeros((32, 32, 3), dtype=np.uint8)
    image[:, :16, 2] = 255
    success, encoded = cv2.imencode(".png", image)
    if not success:
        raise RuntimeError("OpenCV could not encode a PNG image.")
    decoded = cv2.imdecode(encoded, cv2.IMREAD_COLOR)
    if not np.array_equal(image, decoded):
        raise RuntimeError("The decoded PNG differs from the input image.")

    print("Setup passed: FFmpeg is available and PNG encoding/decoding works.")


if __name__ == "__main__":
    main()
