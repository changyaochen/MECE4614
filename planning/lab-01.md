# Lab 1 · Lighting changes the mask

**Weeks 2–3.** Two 90-minute sessions, or one 120-minute block. This follows the Week 1 opening lab and is the first coded lab.

## Role in the sequence

Lab 1 turns the Week 1 human rule into an OpenCV pipeline and isolates illumination as the first failure source. Students use the same station, pocket, washer, and movable lamp. They do not calibrate geometry here; they lock the camera and exposure, change the lamp, and measure how segmentation and the pass/review decision change.

Raw frames and session metadata from this lab feed Lab 3. The mask/decision pipeline also becomes the classical baseline that later labs compare with the learned detector.

## Learning outcomes

By the end of the lab, students should be able to:

- Build an end-to-end pipeline from a live camera frame to a ship/review decision.
- Explain how lighting, exposure, and threshold choice change a mask.
- Compare a fixed threshold with an adaptive or per-lighting method.
- Report false accepts and false rejects with their denominators, overall and by lighting.
- Propose one physical or algorithmic change and predict which error it should reduce.

## Station bring-up and illumination initialization

Done at the start of every session, using the numbered station kit:

1. Assemble the station: mat, overhead camera on the marked bench stop, movable lamp, cable, laptop.
2. Connect the camera stream and capture a test frame.
3. Lock focus, exposure, and white balance; record the values. Do not leave auto-exposure on.
4. **Initialize illumination.** Place the lamp in one of two coarse conditions: **overhead/central** (lamp head near the camera axis, high angle) or **side/grazing** (lamp beyond one edge of the mat, lower angle). Exact lamp coordinates are not controlled. Record a coarse descriptor in `session.json`: side (`overhead`, `left`, `right`, `front`, `back`), height/angle category (`high`, `medium`, `low`), approximate distance category (`near`, `mid`, `far`), lamp brightness setting, diffuser on/off, and shadow direction.
5. Capture an **illumination reference frame** of the empty pocket and mat under the current lamp placement. Save it with the metadata as the lighting fingerprint for that capture block. Optionally record mean/median intensity and the clipped-pixel fraction.
6. Keep the lamp fixed during a capture block. If the lamp is moved, capture a new reference frame and record a new descriptor.
7. Run the readiness check: frame is non-blank, resolution is expected, washer and pocket are visible, camera is stable.

Lab 1 needs **no homography**. Do not try to restore an exact lamp position between sessions; treat lamp placement as part of station initialization and record its coarse condition plus the reference frame. Variation between placements is part of the experiment.

## Physical task

A tray has a marked pocket and a washer. The station should **ship** only when the washer is wholly inside the pocket; a missing washer or a washer beside the pocket should go to **review**. Ambiguous images go to review.

Use the same washer and pocket as Week 1. Keep the matte surface and station orientation fixed during the session.

## Procedure

### Session 1 — Build the decision pipeline (Week 2, 90 minutes)

1. **Bring-up (10 min).** Assemble, connect, lock exposure, save test frame and metadata.
2. **Define the task and rule (5 min).** Record what “ship” means, what “review” means, and what to do with ambiguous images. Label scenes physically before capture.
3. **Capture development images (15 min).** Capture 4–6 images: ship and review, overhead and side lighting, including an empty pocket with a washer beside it. Save the raw frames.
4. **Build the pipeline (35 min).** Implement: frame → pocket ROI → grayscale or HSV → threshold → morphology → contour/area → ship/review decision. Save a mask overlay for each image. Try one fixed threshold and one per-lighting or adaptive option on the development images.
5. **Check on development images (15 min).** Record disagreements and choose one configuration to freeze.
6. **Save and tear down (10 min).** Save the pipeline configuration, development images, and metadata.

### Session 2 — Held-out check and one revision (Week 3, 90 minutes)

1. **Bring-up (10 min).** Repeat the station routine and illumination initialization. Use fresh coarse lamp placements for the check set; record each condition instead of trying to reproduce an earlier placement exactly.
2. **Freeze and capture the check set (15 min).** Freeze the pipeline configuration first. Then capture 6–8 fresh scenes covering overhead and side conditions and both ship/review cases. Record the coarse lighting descriptor and an illumination reference frame for each condition. Label each scene physically before capture; no role rotation or shuffling is required.
3. **Run the check (15 min).** Run the frozen pipeline on those images. Record image ID, lighting, true action, predicted action, mask area, and reason for each decision.
4. **Debrief (15 min).** Count false accepts and false rejects overall and by lighting, using the correct denominators. Compare with the Week 1 human baseline. Pick one failure or borderline image and propose one physical or algorithmic change; predict which error it should reduce.
5. **Revise and retest (25 min).** Apply the single change and test on a few fresh images, if time permits. Do not tune on the check images.
6. **Save and tear down (10 min).** Save raw frames, masks, logs, and metadata for later labs.

## Hand in

One page containing:

- the frozen pipeline configuration and station diagram;
- the results table, overall and by recorded lighting condition;
- a mask failure pair supporting the proposed change;
- the prediction for which error the change should reduce;
- one limit on generalizing from a single part and a single station.

## Instructor notes

- Auto-exposure and auto-white-balance are the main confound. Check that they are locked and recorded before starting the lighting comparison.
- Exact lamp coordinates are not reproducible. Do not demand marked positions; record a coarse descriptor and an illumination reference frame. Keep the lamp fixed within a capture block; if it moves, start a new block and take a new reference frame.
- Keep the matte surface, pocket, washer, and camera orientation consistent; reflections and background clutter create false edges.
- Freeze the configuration **before** the held-out check. A revision must be tested on fresh images.
- If the meeting is only 60 minutes, split the lab across two weeks; do not cut the held-out check or debrief.
- These raw frames and metadata are the seed dataset for Lab 3. Enforce a consistent save location and naming scheme now.

## Artifacts passed forward

- Raw frames with coarse lighting metadata and illumination reference frames.
- Mask overlays and the frozen segmentation/decision configuration.
- The classical ship/review baseline and its error table.
