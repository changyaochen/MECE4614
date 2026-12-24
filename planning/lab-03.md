# Lab 3 · YOLO: train, validate, deploy

**Weeks 8–10.** Three sessions of 90–120 minutes. Students assemble the station at the start of each session.

## Role in the sequence

Lab 3 introduces the learning-based path. Students build a small object-detection dataset from their station captures, fine-tune a YOLO model with the Python `ultralytics` package, choose an operating threshold on validation data, and deploy the model to the reCamera. The deployed detector and its output schema feed Lab 4.

This lab also compares the learned detector with the classical pipelines from Labs 1–2 on the same held-out images. Students should see where the detector helps, where it fails differently, and what deployment costs in accuracy and latency.

## Learning outcomes

By the end of the lab, students should be able to:

- Define detection classes and write an annotation guide for their station task.
- Split data by acquisition session and lighting, not by random duplicate frames.
- Fine-tune a small pretrained detector and read its training curve.
- Choose a confidence threshold using validation data and evaluate once on held-out data.
- Report detector metrics and station-level false accepts/false rejects with denominators.
- Export, compile, and run a model on the camera; measure capture-to-decision latency and compare it with offline inference.

## Station bring-up

Every session:

1. Assemble the numbered station and connect the camera stream.
2. Lock focus, exposure, and white balance; save a test frame and `session.json` with station ID, date, camera ID, exposure, lighting, and mount marks.
3. Run the readiness check. For this lab, geometric calibration is not required for detection, but record the camera pose and session conditions because they affect the dataset.

## Software and deployment path

- Training, validation, and export use the pinned `ultralytics` package in the course environment (`from ultralytics import YOLO`).
- Export the trained model to ONNX, then convert ONNX → MLIR → `cvimodel` with the Seeed/Sophgo toolchain for on-camera inference.
- Conversion is Linux/Docker-oriented. Provide a conversion host or Docker environment, and keep a precompiled reference detector so every team can complete the deployment exercise even if training or conversion runs long.
- Pre-download the chosen pretrained weights before class.
- In a pilot, verify that the pinned Ultralytics model and export settings convert and load on the actual reCamera before students rely on that path. Keep a supported fallback model generation if needed.

## Session 1 — Define the task, build the dataset, run the baseline (Week 8)

1. **Bring-up (10 min).** Assemble, connect, capture a test frame, save metadata.
2. **Define classes and the decision rule (15 min).** Use classes that Lab 4 will count and locate. Agree on an annotation guide: box tightness, partial/occluded parts, ambiguous scenes, and negative images.
3. **Collect and label images (35–45 min).** Reuse captures from Labs 1–2 where possible. Aim for 60–100 images per team across lighting, positions, multiple parts, and hard cases. Label bounding boxes in YOLO format. Split by acquisition session, lighting, or physical scene into train/validation/test; do not put near-duplicate frames from one burst into different splits.
4. **Run the pretrained baseline (15 min).** Evaluate the smallest pretrained YOLO model zero-shot on the held-out split. Record failures before any fine-tuning.
5. **Save and tear down (10 min).** Save the dataset, splits, annotation guide, baseline predictions, and metadata.

**Deliverable:** dataset card (classes, counts per split, acquisition conditions), annotation guide, and zero-shot error table with example failures.

## Session 2 — Fine-tune and choose an operating threshold (Week 9)

1. **Bring-up (10 min).** Assemble, connect, and verify the dataset location.
2. **Fine-tune (25–35 min).** Train the smallest pretrained model at a modest image size (for example 320–416) for a short epoch budget. Run at least two configurations, such as frozen backbone versus full fine-tune, or different augmentation/epoch settings. Save training curves.
3. **Select a threshold on validation (15 min).** Inspect the validation set and choose the confidence/IoU threshold using the station objective, not detector mAP alone. Record the selected threshold before touching the test set.
4. **Evaluate once on the held-out split (20 min).** Report per-class precision/recall and mAP, plus station-level false accepts and false rejects with denominators, overall and by lighting/class. Compare with the classical Lab 1–2 baseline on the same held-out images. Build a failure taxonomy: small parts, background confusion, lighting shift, label noise, leakage.
5. **Save and tear down (10 min).** Save weights, threshold, predictions, confusion matrix, and failure images.

**Deliverable:** training curves, chosen threshold and rationale, held-out error table, confusion matrix, and failure taxonomy.

## Session 3 — Deploy to the reCamera and measure the full loop (Week 10)

1. **Bring-up (10 min).** Assemble, connect, and save a live test frame. Lock exposure.
2. **Export and convert (20–30 min).** Export the model to ONNX and convert to `cvimodel` using the provided conversion host/tooling. Teams whose conversion is still running use the precompiled reference detector, but must still complete the live deployment and measurement steps.
3. **Run on the camera (15 min).** Load the model on the reCamera and confirm inference is running on the device — laptop inference stopped. Record the live test frame and detector output.
4. **Fresh-scene check (20 min).** Capture 8–10 fresh scenes covering lighting, part pose, and classes; label them physically before capture. Compare device, laptop/offline, and classical-baseline errors on the same scenes or held-out images. Record false accepts/false rejects.
5. **Latency and association check (15 min).** Measure capture-to-decision time end to end: streaming, buffering, pre-processing, inference, post-processing, decision. Report median and worst case, not only the inference benchmark. Include one wrong-frame/tray association check using frame ID and timestamp.
6. **Save and tear down (10 min).** Save deployment table, latency log, event/decision schema, and failure example.

**Deliverable:** accuracy and latency comparison across offline, laptop, and camera; one deployment failure; recommendation for when the learned detector is worth its cost over the classical pipeline.

## Output schema for Lab 4

Save detections in a stable schema, for example:

```text
frame_id, timestamp, class, confidence, x1, y1, x2, y2
```

Lab 4 consumes this output without retraining. Make sure the frame ID and timestamp survive export and on-camera inference; they are required for event timing and wrong-frame checks.

## Instructor notes

- Dataset design is the main source of false confidence. Check for near-duplicate frames across splits and for test images captured in the same burst as training images.
- Keep the dataset small and the model tiny. A short, real training run with inspected curves teaches more than a long run students never examine.
- Hold back an instructor-controlled or cross-team physical test set for grading; a team’s own test split can be contaminated.
- Annotation tooling must be ready before Session 1. Provide a tool, a starter capture set, or pre-labeled examples if needed.
- Do not let teams tune the threshold on the test split. Freeze the threshold after validation.
- Conversion is infrastructure, not a student hurdle. Provide a Linux/Docker conversion host, a precompiled reference detector, and one verified end-to-end path before class.
- Watch CPU/GPU time and classroom network access. Pre-cache weights and models.

## Artifacts passed forward

- Trained/compiled detector, selected confidence threshold, and class list.
- Detector output schema with frame IDs and timestamps.
- Held-out error table and classical-vs-learned comparison.
- Live camera test frames and latency measurements.
