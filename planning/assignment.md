# Industrial Machine Vision · Assignments and grading

Instructor guide for the [Spring 2027 syllabus](syllabus.md). Each lab includes an individual coding assignment, an individual explanation in class, and a live team test. Lab 4 is the final project.

## How each lab works

1. **Work independently at home.** Every student implements one Python function and submits their own file before class begins in the due week. Grade each submission against the same hidden cases for that assignment. At full enrollment, expect 30 files per lab and 120 over the semester.
2. **Compare solutions at the station.** After the deadline, teammates can compare results, choose an approach, and combine or revise code for the live system. Keep the original individual submissions unchanged for grading. Each student retains their own coding score regardless of which implementation the team uses.
3. **Test the team system.** The instructor supplies unfamiliar inputs at the station. Everyone on the team shares the station score.
4. **Explain a result independently.** Each student completes a short written diagnosis for Labs 1–3 and answers an individual question during the Lab 4 demonstration.

## Course grades

**Individual work accounts for 70%** of the course grade. This includes 12% for take-home code, 18% for in-class lab explanations, 20% for quizzes, and 20% for the midterm. **Team station tests account for 30%.**

| Component | Individual take-home | Individual in class | Team station test | Course points |
|---|---:|---:|---:|---:|
| Lab 1 · Count washers | 2 | 3 | 5 | 10 |
| Lab 2 · Measure a part | 3 | 4.5 | 7.5 | 15 |
| Lab 3 · Inspect a kit | 3 | 4.5 | 7.5 | 15 |
| Lab 4 · Count and locate moving parts | 4 | 6 | 10 | 20 |
| Six short quizzes, best five at 4 points each | 0 | 20 | 0 | 20 |
| Week 7 midterm, 10 points for an inspection case and 10 for a practical | 0 | 20 | 0 | 20 |
| **Total** | **12** | **58** | **30** | **100** |

Within each lab, assign 20% to the take-home function, 30% to the individual explanation, and 50% to the team test. Multiply the hidden-test score (a fraction from 0 to 1) by the take-home points. Scale each five-point classroom rubric to its column above.

For example, two Lab 2 teammates both earn 6 of 7.5 points for a 4/5 station test. A student who earns 80% on the hidden cases and 4/5 on the individual diagnosis receives 2.4 + 3.6 + 6 = **12 of 15**. A teammate who earns 100% and 3/5 receives 3 + 2.7 + 6 = **11.7 of 15**.

**Use of AI.** Students may use documentation and AI tools during development, with a brief note on what they used and how they checked it. During the station test the team runs its frozen system. During supervised individual assessments students use only the references and tools supplied for the task, without teammates or AI assistants.

## Four take-home functions

Give students a starter file, a local checker, labeled public examples, and the grading rules. The grader supplies inputs in memory, calls the specified function, and checks its return value. No camera, paths, GUI, interactive prompts, internet access, or model downloads are needed. Use the standard library, NumPy, and OpenCV.

| Lab | Released | Individual code due before | Team test | Function |
|---|---|---|---|---|
| 1 | Week 2 | Week 3 | Week 3 | `count_washers(image, roi) -> int` |
| 2 | Week 5 | Week 6 | Week 6 | `diameter_mm(image, H) -> float` |
| 3 | Week 9 | Week 10 | Week 10 | `inspect_kit(detections, threshold) -> tuple[int, int]` |
| 4 | Week 11 | Week 12 | Week 14 | `crossings(tracks, line_x) -> list[tuple[int, int]]` |

### Hidden tests

| Lab | Cases | Scoring per case |
|---|---|---|
| 1 | Empty, single, and multiple washers under both lighting conditions, including decoys outside the rectangle. | Full credit for the exact count inside the rectangle. |
| 2 | Parts at the center and corners of the image, measured independently with calipers. | Full credit for a finite outer diameter within the published absolute error limit in millimeters. |
| 3 | Saved detector outputs with duplicates, low-confidence boxes, empty trays, and equal totals with different classes. | Half credit for each correct class count. |
| 4 | Tracks of paused, returning, and closely spaced parts. | Match each predicted crossing to at most one reference event for the same ID within one frame. Missed and extra events both reduce the score. |

**Input conventions**

- Labs 1–2 use OpenCV images, uint8 arrays of shape (height, width, 3) in BGR order. A region is (left, top, right, bottom) in pixels. The right and bottom limits are exclusive. In Lab 1 use 0–5 separated washers clear of the boundary. Count only fully enclosed washers. In Lab 2 supply one flat washer and the matching 3 × 3 homography H from image pixels to table millimeters.
- Lab 3 supplies candidate rows (class, confidence, left, top, right, bottom) with class 0 for washers and 1 for nuts. Keep scores at or above the supplied threshold. Process in descending score order, breaking ties by input order. Suppress a box if its intersection over union with a previously retained box of the same class exceeds 0.5. Return counts in washer, nut order. Work through this rule in Week 9.
- Lab 4 supplies ordered rows (frame, track ID, center x). Count the first transition from x < line_x to x ≥ line_x for each ID. Use the first observed frame on the new side. A track first seen on the right has no crossing until it goes left and crosses forward. No event is earned for a return or a second forward crossing of the same ID.

**Example public case.** A frame contains three washers. Two lie inside the marked rectangle and one is entirely outside. The expected count is 2. In class, show a new mask and ask how the result would change if a shadow joined the two inside washers.

**Scoring.** Award partial credit across independent cases. Average scores within each announced condition, then average those conditions equally. For Lab 4 maximize one-to-one matches and score each sequence as twice the number of matches divided by the sum of predicted and true event counts. Give full credit if both lists are empty. Score malformed results or exceptions as zero for that case. Report which conditions need work.

**Test sets.** Hold back different physical arrangements and capture runs from the public examples. Neighboring frames of a single video stay together. Use the same hidden cases for everyone. Keep the test inputs, answer keys, and grades outside the course repository. Supply fixed model outputs and tracks so the last two assignments can be assessed independently of GPU hardware and earlier labs. Reserve actual training, deployment, and live tracking for the station.

**Grading environment.** Record the course revision, Python patch version, and test set version at release. Build one CPU grading environment from that revision's `pyproject.toml` and `uv.lock` with the course installer. Invoke its Python explicitly. Run public checks on macOS, Windows, and Linux before release. Run submissions in fresh, isolated workers with no network, credentials, or access to personal files, strict time and memory limits, and only the current inputs available. Keep the scoring process and answer keys outside the worker. A Python virtual environment separates dependencies but does not provide this execution boundary.

## Walking the room

Use the following schedule for Labs 1–3. Lab 4 has longer demonstration slots with an individual defense in Week 14.

Publish the allowed scene conditions, scoring criteria, error limits, and one practice example in advance. Keep the actual inputs unseen. Prepare equivalent test cards with the same three types of trial for everyone. Vary the order, exact parts, positions, and counts within those constraints. Draw a card at the bench and record its ID.

| Minutes after break | Activity |
|---|---|
| 0–30 | Everyone sets up, checks the station, and runs a practice example. At minute 30 all teams save their code, configuration, model, and calibration as applicable. No further tuning during scoring. |
| 30–70 | Visit up to ten stations for four minutes each, including changeover. Other teams use their frozen systems for the broader experiments in the lab plan and save results. |
| 70–80 | All students complete an individual exercise simultaneously. Use equivalent printed problems with different values or images. |
| 80–90 | Collect scores, save logs, and pack up. |

Have each team provide a single run/reset control and a visible result with its supporting image or event log. Allow about 30 seconds to verify the setup, two minutes for three short trials, one minute to inspect evidence and score, and 30 seconds to move. Record the first output after the agreed trigger for each trial. Rotate which student operates the station across labs. Keep the scoring visit separate from coaching.

For each lab, award **one point for each of three trials**, **one for verifiable live evidence**, and **one for a broader comparison** recorded in class. Three trials demonstrate operation but give a poor estimate of reliability. For the comparison point, require the same additional cases or sequences across teams, a table or plot with the specified metrics and sample sizes, and one conclusion supported by the data. Check it after class. Score each item independently. A team can earn evidence and comparison points even when an algorithm fails.

If a supplied cable, camera, or conversion service fails, record the fault and run an equivalent test on a spare or at a makeup session. Use an equivalent new card for any interrupted test. A normal algorithm error stands. Keep out-of-scope stress cases for discussion.

## Four station tests

### Lab 1 · Count stationary washers

**Test area.** Mark a rectangle large enough for five separated washers. The program counts washers wholly inside it and shows one marker per counted washer. Ship only when the count is one. Keep parts flat, separated, and clear of the boundary. Use the same washer size and two familiar lighting conditions.

1. Put a washer just outside the empty rectangle. Expect zero and review.
2. Put one washer inside at a new position. Expect one and ship.
3. Switch to the other light and place a randomly chosen two to five washers inside. Expect the exact count and review.

Award each trial for the correct count and action. The evidence point requires a fresh image with the region and counted objects marked. For the comparison point, show exact counts and ship/review errors under both lights on additional scenes. Use touching washers as an ungraded challenge.

### Lab 2 · Measure an unknown part

**Instructor kit.** Premeasure coded parts with calipers. Publish the acceptable diameter interval and a separate maximum measurement error. Choose scored parts far enough from either decision boundary that a measurement within the error allowance yields an unambiguous decision.

1. Put a conforming part near the center.
2. Move that part toward a randomly chosen corner in the calibrated area.
3. Substitute an undersized or oversized part without revealing its diameter.

For each trial award half a point for diameter within the measurement error limit and half for the right accept/reject decision. The evidence point requires the fitted rim and an independent grid check. For the comparison point, report the change in error when raising a part above the calibrated plane. Do not apply the planar tolerance to that raised part.

### Lab 3 · Recognize a mixed kit on the camera

**Training contract.** Announce the two classes in Week 8, for example washers and hex nuts. Supply both classes in training and practice. A complete kit contains exactly one of each. Keep the washer-only comparison with Lab 1 as a separate experiment.

1. Present a complete kit.
2. Substitute a second washer for the nut, keeping the total count at two.
3. Remove one part or add a third, changing the positions.

Award each trial for the correct count **by class** and the resulting complete/review decision on the device. The evidence point requires the camera's model identifier and fresh device-side predictions responding to the scene changes with laptop inference stopped. A laptop may display results. For the comparison point, show matched laptop and camera results with timing boundaries labeled. If course infrastructure blocks conversion, use the matched reference model pair for deployment and check the team's own trained model on the common test set separately. Record which model produced each result.

### Lab 4 · Count crossings and locate a part

**Motion contract.** Count left-to-right crossings only. Use a marked lane and a rehearsed speed range. Reset between trials. Define the mat origin, axes, and units before testing.

1. Move one part across, pause, then slide it back. Expect one forward event and no reverse event.
2. Move two separated parts across in succession. Expect one forward event per part, in order. Check the log so a miss and a duplicate cannot cancel.
3. Stop a part with its center over an instructor-selected grid mark. Compare the reported table coordinates against that mark using straight-line distance in millimeters.

Award one point for each correct event sequence and one for position within the published error limit. The evidence point requires event IDs, timestamps, and a current position overlay. For the comparison point, show one sequence before and after a recovery rule, including misses, duplicates, and delay. Keep severe occlusion and raised parts as diagnostic examples.

**Pilot before assigning numbers.** Establish realistic diameter and position error limits with the actual kits, including repeat setups and corner placements. Rehearse the four-minute visit. Check lighting ranges, model conversion, and the motion sequence before promising a threshold or a timing target.

## Individual lab exercise

For Labs 1–3 give everyone a short printed case, including students whose systems worked perfectly or failed to start. For Lab 4 use an oral question during the demonstration. Award **2 points** for correctly reading the evidence or calculating a result, **2** for explaining a plausible mechanism supported by the evidence, and **1** for a specific test and predicted outcome. These are practice examples.

| Lab | Evidence and prompt | What a strong answer includes |
|---|---|---|
| 1 | The image has four washers. The binary mask has three connected regions, one nearly twice the usual area. What happened? | Two washers may have merged. Look for a bridge in the mask, reduce closing or separate the washers, and predict four components. |
| 2 | A 20.00 mm part measures 20.04 mm at the center and 20.64 mm at a corner. How would you isolate the cause? | The signed errors are +0.04 and +0.64 mm. Compare independent grid errors with rim overlays at both positions to distinguish mapping error from edge selection. |
| 3 | A detector reports 22 ms inference but the decision arrives after 210 ms. The deadline is 180 ms. Can the station keep up? | The decision is 30 ms late. If the same timing trace covers both measurements, 188 ms lies outside inference. Instrument a suspected stage such as queueing and predict how reducing it changes total delay. |
| 4 | Three parts crossed. The log shows A, A, C. The total is three. Did the station work? | One extra A and one missed B. Inspect the tracks and line state, then test a rule against both repeated and missed events. |

## Other individual evidence

- **Quizzes.** Start Weeks 2, 4, 5, 8, 9, and 11 with eight minutes on prior material, using the usual recap time. Ask for one quantitative prediction and one explanation from an image, overlay, or log. Give two points for each. Release worked answers after class.
- **Week 7 midterm.** Use 25 minutes before the break for an individual written case and 25 for the lesson on selecting a method. After the break allow 15 minutes for setup, three 10-minute practical rounds at ten stations, 25 minutes for the existing team integration exercise, 10 minutes for discussion, and 10 to pack up. The team exercise is formative.
- **Practical.** Issue each student a fresh part and a candidate calibration. Using a common local starter program, verify the mapping on a known grid point, select a valid calibration, measure the part, and justify a disposition. Collect a named image overlay and a short answer sheet. Award 3 points for the calibration check, 3 for measurement, 2 for the decision, and 2 for supporting evidence. Students awaiting their turn work separately on practice cases. Reset the station between students within each slot.
- **Lab 4 final demonstration.** Use Week 13 to integrate and rehearse. In Week 14 freeze all configurations after setup. Within each nine-minute slot allow five minutes for the Lab 4 station test, three for individual questions, and one for changeover. Give each student a different question about the displayed results. Use the station and individual rubrics above.

## Instructor scorecard

Use one copy per test week. Record observed values in the trial cells alongside the points. Keep exact test inputs and completed grade sheets outside the public repository.

| Station | Card | Trial 1 /1 | Trial 2 /1 | Trial 3 /1 | Live evidence /1 | Comparison /1 | Team /5 | Notes |
|---|---|---|---|---|---|---|---|---|
| 01 | | | | | | | | |
| 02 | | | | | | | | |
| 03 | | | | | | | | |
| 04 | | | | | | | | |
| 05 | | | | | | | | |
| 06 | | | | | | | | |
| 07 | | | | | | | | |
| 08 | | | | | | | | |
| 09 | | | | | | | | |
| 10 | | | | | | | | |
