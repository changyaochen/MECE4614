# Lab 2 · Measure to tolerance

**Weeks 4–5.** Two 90-minute sessions, or one 120-minute block. Students assemble and calibrate the station at the start of each session.

## Role in the sequence

Lab 2 turns edges and contours into a metric measurement and a pass/fail decision. It introduces the full planar calibration procedure — checkerboard, homography, table origin, and verification against a physical ruler — that Lab 4 reuses as a routine.

A calibration is valid only for the assembled station and camera pose of that session. Students save the procedure, conventions, and calibration file, but must verify or recompute calibration after reassembling the station.

## Learning outcomes

By the end of the lab, students should be able to:

- Detect edges/contours and fit a circle or equivalent feature to estimate part dimensions.
- Compute and verify a pixel-to-table homography from a rigid checkerboard.
- Compare an image-based measurement with an independent caliper/ruler measurement.
- Report accuracy, repeatability, and error by position and height.
- Make a tolerance decision and explain whether calibration or edge selection dominates the error.

## Station bring-up and calibration

### Every session

1. Assemble the numbered station: mat with marked origin and x/y axes, overhead camera on the bench stop, lamp positioned using the bring-up lighting routine and logged coarsely, laptop, and cables.
2. Connect the camera stream and capture a test frame.
3. Lock focus, exposure, and white balance; record the values.
4. Save a test frame and `session.json` with station ID, date, camera ID, exposure, coarse lighting descriptor, illumination reference frame, mount marks, and calibration file name.

### Calibration procedure (introduced in this lab)

1. Measure the printed checkerboard square spacing with a ruler for the kit; do not trust the printed label. Record the measured value.
2. Place the rigid checkerboard flat on the mat plane, fully inside the camera view and close to the part location.
3. Detect the checkerboard corners; verify the detected corners visually and correct them if needed.
4. Compute the homography between image pixels and table coordinates. Define the table origin and axes on the mat.
5. Save the calibration image and `calibration.json` containing the homography, measured square size, table origin, camera/session ID, and residual.
6. Verify by projecting several known table points (center and corners) back into the image and measuring their locations with a ruler or marked grid. If the error is above tolerance, fix the setup and recalibrate.

**Do not move the camera after calibration.** If the camera or mount is bumped, recalibrate.

## Physical task

Measure a part and make a tolerance decision: accept if the measured diameter (or other specified feature) is within the tolerance, otherwise reject. Use parts with known physical sizes, including near-tolerance parts, parts at the center and corners of the view, and one part raised on a small riser.

## Procedure

### Session 1 — Calibration and measurement pipeline (Week 4, 90 minutes)

1. **Bring-up and calibration (25 min).** Assemble the station, lock exposure, measure the checkerboard, compute the homography, and verify center and corners. Save the calibration artifact.
2. **Define the tolerance task (5 min).** Specify the feature to measure, the tolerance, and the pass/fail rule. Define ambiguous cases.
3. **Collect reference measurements (15 min).** A second partner measures every part independently with a caliper or ruler before capture and records the values.
4. **Capture and build the pipeline (30 min).** Capture parts at center, corners, and on the riser. Implement: frame → ROI/rectification → edge or contour/circle fit → pixel diameter and centroid → homography to millimeters → toleranced decision. Save overlays and measurements. Repeat one part several times to estimate repeatability.
5. **Save and tear down (15 min).** Save calibration image, homography, raw frames, measurements, and metadata.

### Session 2 — Held-out measurement check and error budget (Week 5, 90 minutes)

1. **Bring-up and calibration check (20 min).** Assemble the station. Verify the saved calibration against the grid; recompute if the camera moved or the check fails.
2. **Select the check set (10 min).** Set out 8–10 fresh parts or placements, including near-tolerance cases, corner positions, and one raised part. Measure each with the caliper/ruler and record the values before running the pipeline.
3. **Run the check (20 min).** Run the pipeline on the prepared parts. Record true size, predicted size, error in millimeters, predicted decision, true decision, position, height, and edge settings.
4. **Debrief and compare edge choices (20 min).** Compute bias, repeatability, worst-case error, and false accept/false reject counts. Compare at least two edge selections (for example, different Canny thresholds or contour filters). Separate calibration error from edge-selection error and repeatability.
5. **Height/parallax check and failure analysis (10 min).** Compare the raised-part error with the flat-plane error. Explain the monocular limitation. Pick one failure or near-tolerance case and propose a change; predict its effect.
6. **Save and tear down (10 min).** Save the check table, error plots, calibration artifact, and failure images.

## Hand in

- The calibration image and `calibration.json`, including the homography, measured square size, table origin, and residual.
- A grid-verification record for center and corners.
- The held-out check table with true and predicted sizes, decisions, and errors.
- An error budget separating calibration error, edge-selection error, repeatability, and height/position effects.
- One near-tolerance failure and a proposed change.

## Instructor notes

- Printed checkerboards are not perfectly accurate. Measure the square spacing once per kit and keep that record with the calibration.
- Calibrate on the plane where the feature is measured. A part with thickness or a raised part sits above the mat plane; show the resulting parallax error rather than hiding it.
- Watch for oblique camera pose, lens distortion, focus, part color, and glare. These change edge selection and circle fits.
- Record caliper/ruler truth before running the pipeline so the measurement is not anchored to the prediction. A second partner should take the reference measurements when possible.
- The calibration artifact is **session-specific**. In future labs students must verify it against the grid or recompute it; do not carry a homography across station reassembly.
- If time is short, reduce the number of check parts rather than skipping calibration verification or the height check.

## Artifacts passed forward

- Calibration procedure, coordinate conventions, `calibration.json`, and the checkerboard verification image.
- Measurement/edge-selection code and the tolerance-decision baseline.
- Raw captures with physical ground truth, lighting, position, and height metadata.

Lab 4 reuses the calibration procedure and code, but must re-verify or recompute calibration for its own assembled station.
