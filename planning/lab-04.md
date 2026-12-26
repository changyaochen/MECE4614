# Lab 4 · From detections to actions: count and locate

**Weeks 11–12.** Two 90–120 minute sessions. Students assemble and verify the station at the start of each session.

## Role in the sequence

Labs 1–3 answer “what is in this image?” Lab 4 answers “what happened over time, and where should the machine act?” It turns detector outputs into persistent object IDs, one event per part crossing a line, and a table coordinate for picking.

It reuses the Lab 3 detector and the Lab 2 calibration procedure, but it must re-verify calibration for the newly assembled station. This lab is the bridge to the capstone and robotics work.

## Learning outcomes

By the end of the lab, students should be able to:

- Distinguish detection from tracking and explain why one object must produce one event.
- Track objects across frames and handle a short miss or hand occlusion.
- Implement a line-crossing event with deduplication and timestamps.
- Map a pixel centroid through a homography to a table coordinate in millimeters.
- Measure count errors, event latency, and pick-location error against recorded ground truth.
- Propose and test a recovery rule for a missed or duplicated event.

## Station bring-up and calibration check

Every session:

1. Assemble the numbered station: mat with a marked line, table origin, and x/y axes; overhead camera on the bench stop; lamp positioned using the bring-up lighting routine and logged coarsely; laptop and cables.
2. Connect the camera stream, capture a test frame, and lock focus/exposure/white balance.
3. Save a test frame and `session.json` with station ID, date, camera ID, exposure, coarse lighting descriptor, illumination reference frame, and mount marks.
4. **Verify calibration for this session.** If a previous `calibration.json` exists, use it to project several known grid points and measure the error. If the camera was moved or the error is above tolerance, run the Lab 2 checkerboard calibration again: detect corners → homography → save new calibration image and JSON. Never assume the previous session’s homography is valid.
5. **Motion-blur preflight (5–10 min).** Slide a part across the mat slowly, at normal speed, and quickly. Inspect captured frames. Adjust exposure, lighting, or the chosen slide speed so the part is usable, then freeze the choice and record it.

## Physical task

A part is slid by hand across a line drawn on the mat. The system should report **one event per physical part crossing**, with a timestamp and an approximate table coordinate for a pick action.

Stage:

- single crossings at different positions;
- two parts close together;
- one part briefly hidden by a hand;
- one part raised on a small riser to expose the height/parallax limitation.

No conveyor or robot is required. A student stages parts and moves them; another student records ground truth.

## Pipeline

Use the Lab 3 detector output (`frame_id`, `timestamp`, class, confidence, box) and build:

```text
detector output → tracker → persistent ID → side-of-line state
→ crossing event once → event log with timestamp/frame ID
→ centroid through homography → table coordinate in mm
```

The line can be defined in table coordinates and mapped into the image through the homography, or marked physically and converted using the same convention. Whichever convention is used, document it.

A simple tracker is enough: match boxes frame to frame by centroid or IoU, give matched boxes the same ID, and create a new ID when a box appears without a match.

## Procedure

### Session 1 — Build and debug the event loop (Week 11, 90–120 minutes)

1. **Bring-up, calibration check, and motion-blur preflight (25 min).** Assemble, verify or recompute calibration, and choose settings that freeze motion adequately.
2. **Define the scene and line (5 min).** Mark the table line and axes. Define what counts as a crossing and which direction counts positive.
3. **Build the loop (35–45 min).** Connect detector → tracker → side-of-line state → event. Write one event with frame ID, timestamp, part ID, and centroid. Convert the centroid to table coordinates using the verified homography.
4. **Development runs (20 min).** Slide a few parts slowly. Confirm one event per part. Debug duplicate events, missed crossings, ID switches, and wrong coordinates.
5. **Check the pick point (10 min).** Put a sticker or marker at the predicted table coordinate and measure the error with a ruler. Try center and corner positions; try the raised part.
6. **Save and tear down (10 min).** Save calibration, event log, test sequence, and observed errors.

### Session 2 — Held-out sequence check and recovery rule (Week 12, 90–120 minutes)

1. **Bring-up and calibration check (20 min).** Assemble and verify calibration again; recompute if needed.
2. **Prepare the check sequence (10 min).** A partner stages 8–10 crossings and records the true count, order, positions, and which case is occluded/raised before running the pipeline.
3. **Run and score (20 min).** Compare true count with predicted count; count missed events, extra/duplicate events, and ID switches. Measure event latency from crossing to event log. Measure pick error at center, corners, and raised height.
4. **Recovery rule (20 min).** Choose one rule, for example: require two consecutive confirmations before an event; keep an ID alive through a two-frame miss; or flag low-confidence events for manual review. Test it on a fresh sequence and compare missed counts, duplicate counts, and latency before and after.
5. **Debrief (15 min).** Explain one failure sequence. State the monocular height limitation and the evidence for it. Decide when the system should reject or ask for manual review rather than act.
6. **Save and tear down (10 min).** Save event logs, error tables, pick-error map, failure sequence, and recovery-rule comparison.

## Hand in

- Event log schema and a sample event log.
- Count/error table: true count, predicted count, misses, extras/duplicates, ID switches.
- Latency from crossing to event (median and worst case).
- Pick-location error at center, corners, and raised height, with the measured grid evidence.
- One failure sequence and the tested recovery rule, with before/after results.
- A statement of the monocular height limitation and one limitation on generalizing to new parts or stations.

## Instructor notes

- **Calibration is not inherited from Lab 2.** Students may reuse the code and procedure, but every reassembled station must verify or recompute calibration. Use the old calibration first and measure its error — that is the lesson.
- Motion blur is new relative to earlier labs. Do not skip the preflight; a high detector threshold and a fast slide can make objects disappear for several frames.
- Keep the Lab 3 confidence threshold fixed during Lab 4. If changing it, treat it as a controlled variable and retest on held-out scenes.
- Provide a minimal tracker template so students spend lab time on event logic, occlusion, and error measurement rather than inventing a tracker from scratch.
- Check for frame/timestamp association: a late decision must be tied to the frame and part that produced it.
- Stage occlusion deliberately, but keep hands clear of the camera and lamp. Use small parts and a matte surface.
- If time is short, reduce the number of check crossings before cutting calibration verification or the pick-error measurement.

## Capstone connection

The capstone can extend this loop with a new task, a different part, or a real actuator. The evidence standard stays the same: held-out trials, count or decision errors with denominators, end-to-end latency, a pick-location check, and a documented recovery rule.
