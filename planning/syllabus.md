# Industrial Machine Vision · Spring 2027

We meet once a week for 14 weeks. Each class begins with a lecture followed by a hands-on lab session.

Start with a tray that should ship only if a washer sits entirely inside its marked pocket. Keep the tray, parts, and camera in use as the questions change. Can we see the washer? Is it the right size? Can a learned detector handle cases the first rule missed? Can we count the moving parts and tell a machine where to pick one up?

## Four lab assignments

**Each student submits four Python files over the semester, one per lab.** Work independently and submit each function before the indicated class begins. Use the public examples to test your code. Everyone's submission is graded individually against the same hidden cases for that lab.

After the deadline, compare approaches with your teammates and decide which parts to use in the shared system. Your coding grade stays with your original submission. The live station test earns a shared team score. See the [function specifications and grading rules](assignment.md#four-take-home-functions).

| Lab and course weight | Individual function | Due before class | Live team test |
|---|---|---|---|
| [1 · Lighting and segmentation](lab-01.md) · 10% | Count washers inside a specified region of an image. | Week 3 | **Week 3.** Count an unseen arrangement under two lights. Ship only when exactly one washer is inside. |
| [2 · Measurement to tolerance](lab-02.md) · 15% | Estimate a part's diameter from an image and its calibration. | Week 6 | **Week 6.** Measure unfamiliar parts at different positions and check decisions against caliper readings. |
| [3 · Train and deploy a detector](lab-03.md) · 15% | Filter saved detections and count washers and hex nuts separately. | Week 10 | **Week 10.** Run the detector on the reCamera. Distinguish a complete kit from a substitution with the same total count. |
| [4 · Count and locate parts](lab-04.md) · 20% | Identify forward crossings in a sequence of tracked positions. | Week 12 | **Week 14.** Count crossings without duplicates, ignore a return pass, and report a stopped part's position in millimeters. Lab 4 is the final project. |

## Grading

| Assessment | Individual | Team |
|---|---:|---:|
| Four take-home coding assignments | 12% | — |
| In-class lab diagnoses (Labs 1–3) and oral defense (Lab 4) | 18% | — |
| Six eight-minute quizzes in Weeks 2, 4, 5, 8, 9, and 11, best five counted | 20% | — |
| Week 7 midterm, written case and hands-on practical | 20% | — |
| Four live station tests | — | 30% |
| **Total** | **70%** | **30%** |

The four labs together account for 60% of the course grade. Within each lab, the take-home function earns 20% of the lab grade, the individual diagnosis or defense earns 30%, and the team station test earns 50%. Week 1 is for practice.

You may use documentation and AI tools during development. Briefly describe what you used and how you checked the result. Complete supervised individual assessments without help from teammates or AI tools.

## Weekly plan

### Weeks 1–3 · Can the station tell whether the tray is complete?

| Week | Lecture | Lab session |
|---|---|---|
| 1 | **From a part to a decision.** Define ship and review, the cost of each mistake, and how to establish the truth before capture. Relate working distance, field of view, pixels across a feature, focus, exposure, and glare to the washer's visible rim. Demonstrate the camera connection. | **Commission the station.** Mount the reCamera, connect over USB, open the stream, and save a frame in Python. Use the [opening exercise](../site/labs/week-01.qmd) to test a human rule on shuffled images under two lights. Keep the images and a difficult case for Week 2. |
| 2 | **From pixels to a mask.** Read an image as a NumPy array. Crop a region of interest, inspect histograms, and predict how smoothing and thresholding affect small features. Demonstrate counting connected components. | **Assignment 1, build.** Mark an area large enough for five washers. Save an empty reference under each light. Compare fixed and adaptive thresholds. Mark each detected washer and report the count. Ship when exactly one is inside. |
| 3 | **From a mask to a decision.** Use morphology, area, and containment to separate washers from shadows and ignore parts outside the marked area. Work through false accepts and false rejects with their respective denominators. | **Assignment 1, test.** Check the mask, freeze settings, and run the live count test. Record exact counts and decision errors by lighting condition. Diagnose a failure. Save the original rule for Week 9. |

### Weeks 4–7 · Is the measurement good enough to accept the part?

| Week | Lecture | Lab session |
|---|---|---|
| 4 | **Where is the edge?** Use intensity profiles, gradients, contours, and circle fitting to estimate the outer diameter. Discuss sampling, blur, and the distinction between repeatability and accuracy. | **Assignment 2, measure in pixels.** Keep one washer at the image center and take repeated captures. Compare two ways of choosing the outer rim. Plot the spread in fitted diameter and inspect the overlays. Record independent caliper measurements for later use. |
| 5 | **From pixels to millimeters.** Introduce perspective projection, lens distortion, a table coordinate system, and a planar homography. Show why a single scale factor can fail across the image and why verification needs independent points. | **Assignment 2, calibrate.** Measure the checkerboard spacing, fit the image-to-table mapping, and check unused grid points at the center and corners. Transform the rim points into table coordinates before fitting the diameter. Compare with the caliper. |
| 6 | **What can we trust near a tolerance limit?** Separate bias, repeatability, and position-dependent error. Predict the effect of raising the part above the calibrated plane. Define when to send a borderline measurement to review. | **Assignment 2, verify.** Reassemble and check the old calibration before using it. Test fresh placements, near-limit parts, and a raised washer. Compare the errors with the tolerance. Combine presence and size checks into a single inspection decision. |
| 7 | **Individual case.** Interpret a failed inspection. **Choosing a vision method.** Decide when to change lighting, geometry, or the algorithm. Introduce classification, detection, and segmentation. | **Individual practical.** Each student verifies a calibration, measures an unfamiliar part, and justifies the decision. Then teams combine the presence and size checks on unfamiliar trays and choose one difficult condition to revisit with a learned detector. |

### Weeks 8–10 · When does a learned detector help?

| Week | Lecture | Lab session |
|---|---|---|
| 8 | **From hand-designed features to learned features.** Connect Week 2 filters to convolutional features. Introduce YOLO boxes, classes, confidence, and overlap. Work through ambiguous labels and how neighboring video frames can leak across splits. | **Assignment 3, build a dataset.** Define a complete kit as one washer and one hex nut. Label both classes, including missing and substituted parts. Include empty and washer-only scenes. Separate acquisition runs into training, validation, and test sets. |
| 9 | **Training and evaluating a detector.** Explain transfer learning, augmentation, overfitting, intersection over union, precision and recall. Demonstrate confidence filtering and non-maximum suppression on overlapping boxes. | **Assignment 3, train on laptops.** Fine-tune a small YOLO model. Select a confidence threshold on validation data. Freeze it and compare the detector-based rule with Assignment 1 on the same unseen trays. Save the model and submit it for conversion. |
| 10 | **What changes at the edge?** Trace resizing, export, quantization, inference, and postprocessing. For a moving tray, derive the available decision time from speed, distance, and actuator delay. Separate inference time from total response time. | **Assignment 3, deploy.** Load the converted model and test mixed kits on the reCamera with laptop inference stopped. Compare matched laptop and camera predictions and time live decisions. Keep frame IDs, timestamps, and boxes for Week 11. |

### Weeks 11–14 · Can the station act on the right part at the right time?

| Week | Lecture | Lab session |
|---|---|---|
| 11 | **From detections to events.** Relate speed, exposure, and frame rate to blur and missed observations. Introduce object association, persistent IDs, and a directional crossing rule that prevents double counts. | **Assignment 4, count.** Slide parts across a line by hand. Use a starter tracker and implement the event logic. Test close pairs and brief occlusion. Compare with a teammate's independent record. Replay a failure with one recovery rule and check for extra delay. |
| 12 | **From a detection to a pick point.** Revisit coordinate frames, the choice of grasp point, parallax, and how far a part moves before a decision arrives. Define when to withhold a pick. | **Assignment 4, locate.** Recheck the mapping from Assignment 2 and connect it to the tracker. Test forward and reverse crossings, then locate a stopped part at a new grid position. Estimate motion error from the Week 11 timing log. |
| 13 | **Industrial system integration.** Define an operating range, a measurable acceptance criterion, and a test that could disprove a performance claim. Review examples of missed parts, stale results, and unnecessary rejects. | **Assignment 4, integrate.** Connect the detector, tracker, and coordinate mapping. Vary the part speed or lighting. Test a recovery rule, measure missed and duplicate events and delay, and rehearse the complete sequence. |
| 14 | **Commissioning and handoff.** Review what an operator needs to know before using the system. Show how to present a performance claim, its limits, and a recovery procedure. | **Assignment 4, final test and defense.** Each team counts crossings and locates a part. Each student explains a result. |

## Worked examples for the slides

These numbers are for discussion. Students replace them with measurements from their stations.

| Week | Ask before going to the bench | Prediction to test |
|---|---|---|
| 1 | A 1,280-pixel-wide frame covers 160 mm of the table. How much detail do we have for a 0.5 mm rim? | About four pixels across the rim near the center. Double the field width at the same resolution and the rim spans about two pixels. Does the hole still survive smoothing? |
| 5 | A 20 mm washer is flat on a riser 10 mm above the calibration plane. The camera looks straight down from 300 mm above the plane. How large will the washer appear when measured using the table calibration? | In the ideal pinhole model, 20 × 300 / 290 ≈ 20.69 mm. Predict the sign of the error before the Week 6 riser test. |
| 9 | Every washer in a set of images has a correct detection box. How many trays should ship? | There is too little information. A correctly detected washer can be outside the pocket. Have the class draw a pair of images that separates detection quality from inspection quality. |
| 10 | A tray travels 120 mm to a diverter at 400 mm/s. The actuator needs 80 ms and the controller reserves 40 ms for timing variation. How much time is left for vision? | The tray takes 300 ms to reach the diverter, leaving 180 ms for capture through decision. Ask which parts of that interval the team's timing method actually measures. |
| 12 | At 400 mm/s, what happens if the system reports a perfectly measured position 75 ms late? | The part has moved 30 mm. Compare this displacement with the measured static error and decide which problem to fix first. |

## Teaching and preparation notes

- **For each lab**, release the [individual coding assignment](assignment.md#four-take-home-functions) at the end of the preceding class in Weeks 2, 5, 9, and 11. Use the [instructor guide](assignment.md) for scoring and test-day timing. The linked lab notes provide background experiments and earlier session outlines.
- **Before Week 1**, ask students to complete [software setup](../site/setup/software.qmd) and verify that the installer reads the supplied washer image. The first live capture is from the reCamera in class.
- **At the bench**, rotate responsibility for the hardware, code, and independent reference measurements. Save raw images with part, session, and lighting information from the first meeting. Keep final test scenes separate from examples used to develop either method.
- **For Week 7**, prepare a common starter program and equivalent calibration cases for the individual practical.
- **Before Week 8**, prepare a small labeled starter set and an annotation tool. Use the same washer-in-pocket decision for the classical and learned comparison. A bounding box alone does not establish whether the diameter meets tolerance.
- **Before Week 10**, pilot the export and conversion path on the actual camera. Queue conversions after Week 9. Keep a matched laptop model and precompiled camera model ready so a slow training or conversion job doesn't consume the session. Record which model was tested.
- **For Lab 4**, use the same station, detector, and grid through Week 14. No new robot, conveyor, or model-training project is required.
