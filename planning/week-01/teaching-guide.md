# Camera setup · Week 1 teaching guide

[Slide storyboard](slides.md) · [Bench sheet](bench-sheet.md) · [Original lecture outline](../lecture-01.md) · [Opening lab](../../site/labs/week-01.qmd)

**Opening question.** Would you release a tray if the washer were unmistakable but the edge of its pocket were outside the frame?

Begin with a tight crop, take a vote, then reveal a washer lying just outside the pocket. End with the same tray. By then students should be able to specify what must fit in the frame, estimate how many pixels span the rim, and choose a lighting change that makes their decision easier to defend.

## How to use the storyboard

Each level-two heading starts a slide. The short text above each `notes` block is for students. The notes contain timing, prompts, suggested visuals, and answers. The slide numbers follow the original outline. Use the timing below for this version.

| Slides | Question | Core minutes | Cumulative |
|---|---|---:|---:|
| 01–03 | What makes a tray acceptable, and what has to be visible? | 9 | 9 |
| 04–07 | How much fits in the frame, and how much detail survives? | 19 | 28 |
| 09–12 | What happens to a four-pixel feature during exposure? | 16 | 44 |
| 14–17 | Can moving a light change the count? | 25 | 69 |
| 19–20 | Which setup would you approve, and what would you change first? | 11 | 80 |
| 21–23 | Can another operator reproduce this capture? | 10 | 90 |

### Fitting the lecture and the lab into 150 minutes

**Recommended for the first meeting.** Teach the 90-minute core. For all 12 blind trials, make slides 21–23 the guided first 10 minutes of the published lab. Teams operate the camera while you demonstrate. The time adds up to 80 minutes of lecture and discussion, a 10-minute break, 10 minutes of guided setup, and 50 minutes of team work. Pre-mount the cameras for this version. The remaining 50 minutes cover rule development, blind testing, and debriefing as written.

If you want the lecture and demonstration entirely before the break, choose one row below. These shorter activities are alternatives to the full lab. Keep the physical labels, two lighting conditions, and a frozen rule in every version.

| Teaching before break | Which slides | Break | Time left for teams | Practical scope |
|---|---|---:|---:|---|
| 90 min | Core only | 10 min | 50 min | Set up for 10, develop a rule for 10, test eight scenes for 20, debrief and save for 10. |
| 105 min | Core plus 08, 13, and 18 | 10 min | 35 min | Set up for 10, agree on a rule for 5, test four scenes for 10, debrief and save for 10. |
| 120 min | All slides plus the three extensions below | 10 min | 20 min | Use a ready station. Connect and save a frame for 10, then capture the same tray under two lights and compare for 10. Run the blind trial at the start of Week 2. |

For eight or four scenes, use two or one per combination of physical label and lighting. Report counts with denominators. Treat these as demonstrations of failure modes. They are too small to establish production reliability.

### Three five-minute extensions

1. **After slide 05 · Choose a camera height.** A tray needs 190 × 100 mm of coverage including margin. A team proposes at least three samples across a 0.5 mm feature. For a 1,280 × 720 frame with square pixels and uniform scale, what range of field widths works? Width must be at least 190 mm and at least 100 × 16/9 mm for height. The sampling target requires at most 1,280 × 0.5 / 3 ≈ 213.3 mm. A 200 × 112.5 mm field fits and gives 3.2 pixels. The three-sample target is a design assumption to test on real images.
2. **After slide 10 · Recover the lost light.** Reducing exposure from 5 ms to 1.25 ms cuts smear from four pixels to one. Suppose there were 400 expected photoelectrons before the change. At constant irradiance, expect 100 after it. Ask teams to recover the original shot-noise-limited signal-to-noise ratio while preserving motion sharpness. Four times the irradiance would do it in the ideal model. Predict and then check what happens to glare.
3. **After slide 17 · Break a counting rule.** Put two foreground pixels at opposite corners of a 2 × 2 square. Edge-only neighbors give two components. Allowing diagonal neighbors gives one. Ask what a one-pixel shadow bridge could do to a count of two washers. Have each pair propose one physical change to test before changing the algorithm.

## Reading map

Shree K. Nayar, *First Principles of Computer Vision*, Imaging module, Columbia University, 2022. Page numbers below are the printed footer numbers. Add one for the PDF viewer's page number. The small numbered illustrations within each page have a separate numbering system.

| Reading | Printed pages | Use in this lecture |
|---|---|---|
| **FPCV 1-1 · Image Formation** | 2–5, 8–16, 21–22 | Slides 03–08. Redraw the projection of the washer as a pair of similar triangles. Use the cone of rays at the sensor to distinguish defocus from a change in magnification. |
| **FPCV 1-2 · Image Sensing** | 6–12, 19–22 | Slides 09–13. Trace charge collection and response. Use the shot-noise example to show the cost of a shorter exposure. |
| **FPCV 1-3 · Binary Images** | 1–5, 9–12, 15–18 | Slides 14–18. Use the paired masks to connect a histogram with area, centroid, connectivity, and holes. Contrast the reading's backlighting example with what students can do using one lamp and a matte surface. |

The moving-part calculations, two-grid puzzle, and washer tests are classroom applications. The three readings give the underlying models. Leave detailed calibration, image filtering, and labeling algorithms to their scheduled weeks.

## Demonstration preparation

| Prepare | How to use it | If the live setup fails |
|---|---|---|
| Marked pocket, washer, opaque card | Hide the pocket boundary for slide 01, then slide the card away. | Use the physical tray with no camera. |
| Ruler, flat grid, and a small riser | Measure the width and height visible at the part plane. Show center and corner crops. | Draw the two footprints from slide 05 on the board. |
| A high lamp position and a low side position | At each position, photograph the empty mat and the same loaded tray. Keep the original resolution. | Use a pair of station photos prepared before class. Without photos, use the explicitly illustrative intensities on slide 16. |
| Two 5 × 5 masks | Draw the grids once for slides 14 and 17. Reveal their common statistics before counting the components. | The grids are printed directly on both slides. |
| Instructor laptop, USB data cable, reCamera, station stream address | Verify the [capture command](../../site/setup/hardware.qmd) before class. Check the saved frame dimensions and the settings that the actual camera exposes. | The [bundled three-washer PNG](../../site/downloads/course-washers.png) demonstrates foreground polarity only. It cannot demonstrate glare, noise, or live capture. |

### Files to collect before teaching

Capture these four **real** frames at the same camera pose. The names describe intended shots, not existing files.

- `high-empty.png` and `high-tray.png`
- `side-empty.png` and `side-tray.png`

Use a small registration mark so you can put the washer back in the same place. Record any automatic exposure or white balance behavior. For a controlled comparison, change only the lamp position where the hardware permits. If a highlight moves, inspect whether either rim boundary actually disappears. A bright reflection by itself is insufficient evidence of an inspection failure.

### What students should bring to Week 2

Save the original frames, a station sketch, the human rule, true and predicted labels, and a difficult example. Ask each team to point to one pixel region that changes its judgment. That region becomes the first crop in the OpenCV lesson.
