# Week 1 lecture · Camera setup: from light to evidence

**Course:** MECE E4900E · Industrial Machine Vision
**Slot:** Week 1, 1.5–2 hours
**Topic:** Field of view, resolution, focus, exposure, and lighting
**Followed by:** [Week 1 lab](../site/labs/week-01.qmd)

## Purpose

Students should leave knowing that camera setup is not a prelude to the algorithm; it determines what evidence the algorithm can possibly receive. The lecture uses the washer-in-pocket station as the running example and grounds every setup choice in how an image is formed, sensed, and reduced to a binary decision.

## Learning outcomes

By the end of the lecture, students should be able to:

1. Explain how working distance, field of view, sensor resolution, and lens focus determine pixels per feature.
2. Predict the effect of changing camera height, aperture, exposure time, or light position on the image.
3. Distinguish optical blur, motion blur, noise, and saturation in a captured frame.
4. Read an image histogram and choose exposure and lighting settings that preserve the washer rim.
5. Explain why lighting and thresholding belong to the same setup decision.
6. Complete a station checklist and save a documented reference frame.

## Running example

A 1,280 × 720 video frame (16:9) covers a 160 mm × 90 mm field of view on the table:

```text
horizontal pixel scale = 160 mm / 1280 px = 0.125 mm/px
vertical pixel scale   = 90 mm / 720 px   = 0.125 mm/px
0.5 mm washer rim ≈ 4 px
```

The field of view is an area; with square pixels, one pixel scale applies in both directions. Doubling the field dimensions at the same resolution leaves about two pixels across the rim. Use this example throughout the lecture and ask students to predict the consequences before revealing them.

The reCamera 2002 uses an OV5647 sensor: still images are 4:3 (`2592 × 1944`), while the main video modes are 16:9 (`1920 × 1080` and `1280 × 720`); `640 × 480` is also available in 4:3. Always use the actual captured stream resolution in the calculation.

## Time budget

| Block | Full lecture (~110–120 min) | 90-min cut |
|---|---:|---:|
| Opening: from part to decision | 8 min | 5 min |
| **FPCV 1-1** Image formation | 30 min | 25 min |
| **FPCV 1-2** Image sensing | 27 min | 22 min |
| **FPCV 1-3** Lighting and binary images | 27 min | 22 min |
| Camera connection demo + station checklist | 12 min | 10 min |
| Lab handoff, summary, exit ticket | 6 min | 6 min |
| **Total** | **110 min** | **90 min** |

The 90-minute cut drops slide 8 (lens artifacts), slide 13 (color/response), slide 18 (morphology), and shortens the two activities. Mark these as optional/appendix slides if keeping one deck.

## Slide sequence

### Opening

#### Slide 1 · Camera setup: from light to evidence

**Time:** 2 min

- Course theme: the station makes a decision from an image.
- Today: what must be true before the first line of code runs?
- Promise: by the end, you can explain why a blurry, clipped, or badly lit image is not a “model problem.”

**Visual:** station photo with camera, lamp, mat, pocket, washer.

#### Slide 2 · One tray, one decision

**Time:** 6 min

- Physical task: ship only when exactly one washer sits wholly inside the marked pocket.
- Image chain: light → scene reflectance → lens → sensor → digital image → mask/measurement → decision.
- Two errors have different costs: false accept vs false reject.
- Show two frames of the same tray: one sharp and evenly lit, one with glare or defocus.
- **Ask:** Which image can support a 0.5 mm rim measurement? What information is already missing?

**Instructor note:** This is the bridge to the Week 1 lab’s human rule. Do not spend time on grading or lab logistics here.

### Block 1 · Image formation (FPCV 1-1)

**Source:** `textbooks/fpcv/1-1 Image Formation FPCV.pdf`

#### Slide 3 · The imaging chain

**Time:** 4 min

- Light source → scene geometry and reflectance → lens → image sensor.
- Image formation answers: where does a scene point land on the sensor?
- Image sensing answers: how many photons are converted, with what noise and range?
- Binary-image processing answers: how do we turn pixels into regions and measurements?

**Visual:** simple block diagram with one ray path drawn through lens to sensor.

#### Slide 4 · Pinhole and perspective projection

**Time:** 5 min

- Pinhole: only rays through one center pass; lens gathers more light but preserves the same perspective model.
- Perspective: magnification depends on distance; parallel lines converge; height creates parallax.
- Single-viewpoint property: every pixel corresponds to one ray from one viewpoint.
- **Ask:** If a washer sits on a 10 mm riser, does it appear larger or smaller in an overhead image? Why?

**FPCV link:** pinhole camera, perspective projection, single viewpoint.

#### Slide 5 · Field of view, working distance, and pixels per feature

**Time:** 6 min

- Field of view is a table area: width × height, determined by working distance, lens focal length, and sensor size/aspect ratio.
- Pixel scale = field width / image width (and field height / image height); for square pixels both are equal.
- Wider field of view means fewer pixels per part.
- Use the running example: 160 × 90 mm at 1280 × 720 (16:9 video) gives 0.125 mm/px; 0.5 mm rim ≈ 4 px.
- Double both field dimensions: rim ≈ 2 px. What survives smoothing or slight defocus?
- **Ask:** A feature must be at least 2–3 pixels across to be distinguishable from a shift; which setup changes increase that count without moving the part?

**Visual:** two overhead frames of the same tray, one at 160 × 90 mm FOV and one at 320 × 180 mm FOV; overlay same-size crop.

#### Slide 6 · Lens and focus

**Time:** 4 min

- Lens gathers light; focal length determines bending power.
- Thin-lens law: `1/f = 1/o + 1/i`.
- Example from FPCV: `f = 50 mm`, `o = 300 mm` → `i = 60 mm`.
- One plane in the scene is in focus on the sensor; focus the camera at the part plane.
- Fixed-focus / small module cameras have a designed working distance: check it, do not assume.

**Visual:** lens diagram with object distance `o`, image distance `i`, and plane of focus.

#### Slide 7 · Aperture, defocus, and depth of field

**Time:** 7 min

- Aperture diameter `D`; f-number `N = f / D`.
- A point outside the plane of focus spreads into a blur circle.
- Blur grows with aperture diameter and with distance from the plane of focus.
- Larger aperture (smaller f-number): brighter image or shorter exposure, but shallower depth of field.
- Smaller aperture (larger f-number): larger depth of field, but darker image or longer exposure.
- A point is “acceptably sharp” when its blur circle is smaller than a pixel; that defines depth of field.
- Hyperfocal distance: focused once, everything beyond it is acceptably sharp.
- **Bench consequence:** focus on the washer plane, not the clamp or the lamp; a raised part is outside that plane.

**Formula (instructor reference):**

```text
blur diameter b ∝ f² / N · |o - o’| / (o’ (o - f))
```

**Ask:** If the washer is 0.5 mm thick and sits on a 20 mm riser, which setup parameter would you change before changing the threshold?

#### Slide 8 · Lens effects you will meet on the bench

**Time:** 4 min *(optional in 90-min cut)*

- **Vignetting:** darkening toward the corners; corners get darker than center.
- **Chromatic aberration:** color fringes around high-contrast edges; can shift thresholded edges.
- **Radial / tangential distortion:** straight table lines bow or twist away from the center.
- Wide-angle/fisheye designs trade field of view for distortion and non-pinhole mapping.
- Practical rule: avoid the widest lens you can get away with; keep the tray near the image center; calibrate geometry when measurement matters.

**FPCV link:** vignetting, chromatic aberration, geometric distortion, wide-angle and fisheye cameras.

### Block 2 · Image sensing (FPCV 1-2)

**Source:** `textbooks/fpcv/1-2 Image Sensing FPCV.pdf`

#### Slide 9 · Inside a pixel

**Time:** 4 min

- Sensor array converts photons to electrons to voltage to numbers.
- CMOS vs CCD: both collect charge; CMOS reads voltage per pixel and is common in consumer cameras.
- Each pixel has a microlens and often one color filter.
- Color cameras use a mosaic/Bayer pattern; missing channels are interpolated by demosaicing.
- Resolution is the pixel count, not a guarantee of optical detail.

**Visual:** pixel cross-section with microlens, color filter, photodiode; raw mosaic vs demosaiced image.

**FPCV link:** CCD/CMOS, microlens, color filter mosaic, demosaicing.

#### Slide 10 · Exposure: collecting enough light

**Time:** 5 min

- Image brightness is proportional to aperture area × integration time.
- Controls: aperture, integration/exposure time, gain (ISO-like), and lighting.
- Longer exposure means more light but more motion blur and lower frame rate.
- Gain amplifies signal and noise together; it is not free brightness.
- Auto-exposure may choose different settings frame to frame; lock it for repeatable inspection.
- **Ask:** Which is worse for a moving washer: slightly noisy frame or motion blur? Predict the trade-off.

**FPCV link:** camera response and exposure; integration time; brightness before nonlinear response.

#### Slide 11 · Noise: what changes when you repeat the shot

**Time:** 5 min

- **Photon shot noise:** random arrivals; variance equals mean; scene/brightness dependent; signal-to-noise improves with more light.
- **Read noise:** electronic noise before ADC; sensor-quality dependent.
- **Quantization noise:** ADC step; small for modern 10–12 bit sensors.
- **Dark current:** thermal electrons; matters for long exposures/high temperature.
- **Fixed-pattern noise:** per-pixel gain differences; can be calibrated.
- Repeat the same static frame and inspect variation; averaging reduces random noise but cannot remove a blurry or clipped signal.
- **Ask:** Why does a brighter light or longer exposure make a noisy frame cleaner, and what new problem does it introduce?

**Formula (instructor reference):** shot-noise std ≈ √(mean signal); quantization variance ≈ Δ²/12.

#### Slide 12 · Dynamic range and clipping

**Time:** 4 min

- Pixel has a full-well capacity: beyond it, all values saturate at maximum.
- Minimum detectable signal is set by noise; dynamic range = full-well / minimum detectable.
- An 8-bit image clips at 255; clipped highlights lose edge and texture information.
- Bright metal washers and specular highlights are easy to clip; dark shadows fall below noise.
- **Ask:** Can a threshold recover a rim that is already saturated? No — the information is gone.
- Mention HDR as multiple exposures/single-shot assorted-pixel ideas; time and motion ghosting make it unsuitable for this station.

**FPCV link:** dynamic range in dB, full well, saturation, HDR exposure bracketing and ghosting.

#### Slide 13 · Color, white balance, and camera response

**Time:** 4 min *(optional in 90-min cut)*

- Silicon quantum efficiency and color filters; RGB values are a compressed view of the spectrum.
- White balance changes channel gains; auto-white-balance can change between frames.
- Camera response is often nonlinear (gamma-like), not a linear brightness record.
- For this station, grayscale or fixed white balance is usually more repeatable than color thresholds.
- **Ask:** If the lamp color or auto-white-balance changes, what happens to a fixed RGB threshold?

**FPCV link:** color sensing, Bayer mosaic, camera response function/gamma.

#### Slide 14 · Exposure check: read the histogram

**Time:** 4 min

- Histogram: count of pixels at each gray level.
- Good exposure: washer rim and background occupy separable levels; neither dominates at 0 or 255.
- Clipping: spike at 255; crush: spike at 0.
- Use the histogram before writing a threshold.
- **Activity (2 min):** Show three histograms — dark, clipped, balanced — ask students to pick the usable one and name the failure.

**Visual:** three frames with matching histograms: underexposed, clipped, balanced.

### Block 3 · Lighting and binary images (FPCV 1-3)

**Source:** `textbooks/fpcv/1-3 Binary Images FPCV.pdf`

#### Slide 15 · Lighting geometry and material response

**Time:** 5 min

- Lamp distance, angle, and height change irradiance; reflected brightness depends on surface orientation and material.
- Diffuse/matte surfaces reduce glare; specular metal creates highlights that move with lamp position.
- Shadows create dark regions that can look like parts; backlighting can make objects nearly binary.
- A diffuser spreads the source and reduces harsh highlights.
- Light placement is part of station initialization: log a coarse condition (overhead/left/right/front/back, high/low) and save an illumination reference frame.
- **Bench instruction:** keep the lamp fixed within a capture block; if it moves, take a new reference frame.
- Optional deeper reading: FPCV 3-1 Radiometry and Reflectance; 3-5 Active Illumination.

**Visual:** same washer under overhead diffuse light, side light, and backlight; shadow and specular examples.

#### Slide 16 · From gray to binary

**Time:** 5 min

- Threshold `T` turns a gray image into a binary image `b(x,y) = 1` when `I(x,y) ≥ T`.
- Plot the histogram; choose `T` in the valley between background and object modes.
- Fixed threshold is simple but changes with lighting, exposure, and material.
- Adaptive/local methods can help with uneven illumination but can also amplify noise.
- If the image is not separable, fix the setup before adding threshold logic.
- **Ask:** Which setup failure produces a unimodal histogram? (Glare, blur, overexposure, or shadow.)

**FPCV link:** thresholding, histogram, bimodal valley, characteristic function.

#### Slide 17 · Connected components and geometric moments

**Time:** 5 min

- Binary image → connected components; 4- and 8-connectivity matter for thin rings and corners.
- For each component compute:
  - area (zeroth moment),
  - centroid (first moments),
  - orientation and second moments,
  - roundedness from min/max second moments.
- These are translation/rotation-invariant features useful for counting and simple recognition.
- A washer’s hole can create an Euler number of 1 body minus 1 hole = 0; shadows can create extra bodies.
- **Ask:** Which component features survive lighting changes, and which do not?

**FPCV link:** area/centroid/orientation/roundedness, connected-component labeling, Euler number, multi-object segmentation.

#### Slide 18 · Morphology and mask failure

**Time:** 4 min *(optional in 90-min cut)*

- Binary cleanup uses local neighborhood operations: dilation grows objects, thinning shrinks them.
- Conservative operations avoid merging separate parts or splitting a part into fragments.
- Morphology can remove noise/small holes, but cannot restore a rim lost to blur or saturation.
- Keep morphology as cleanup, not as a substitute for imaging.
- Detailed thresholding/morphology implementation comes in Week 2.

**FPCV link:** iterative modification, Euler differential, dilation/thinning, skeletonization.

#### Slide 19 · Case study: four ways setup ruins the mask

**Time:** 5 min

- Show four frames of the same tray:
  1. glint/specular glare hiding one rim,
  2. defocus blur merging inner and outer rims,
  3. overexposure clipping highlight to 255,
  4. side shadow creating a fake second component.
- For each: what is visible, what mask results, what evidence is lost, which physical control fixes it?
- **Ask:** Rank the fixes by cost: lamp/diffuser, exposure lock, focus distance, threshold change.
- Key line: **you cannot post-process evidence that was never captured.**

#### Slide 20 · Station checklist

**Time:** 5 min

- **Framing:** whole pocket plus margin; measured FOV (width × height); pixels across smallest feature.
- **Focus:** focus on the part plane; check inner and outer rim; secure camera; note DOF.
- **Exposure:** lock exposure/white balance; avoid clipping; inspect histogram; choose motion vs noise trade-off.
- **Lighting:** diffuse, stable coarse position; record condition; capture reference frame.
- **Documentation:** station ID, camera, working distance, exposure, lighting descriptor, reference image.
- **Truth:** define ship/review before capture; record physical ground truth.

**Visual:** a one-page station checklist card students can keep at the bench.

#### Slide 21 · Live camera connection demo

**Time:** 7 min *(if live fails, use pre-recorded frames)*

- Mount reCamera above the pocket; connect USB cable.
- Open `http://192.168.42.1` and confirm the camera page/stream.
- From the course environment, save one frame with OpenCV/course capture script.
- Inspect full-size frame: framing, focus, glare, histogram.
- Move lamp to a side position; save a second lighting reference frame.
- Show the Week 1 lab handoff: keep the raw frames, label them, and choose one difficult case.
- **Instructor note:** use a known-good cable and station; have `site/downloads/course-washers.png` and pre-captured failure frames as backup.

**Reference:** [Hardware setup](../site/setup/hardware.qmd)

### Closing

#### Slide 22 · What changes in the lab

**Time:** 3 min

- Lab: mount camera, connect, save first frame, define human ship/review rule, test under two lighting conditions.
- You will use the pixel-scale calculation, histogram, and lighting descriptor today.
- Keep images and one difficult case for Week 2.
- Don’t spend lab time chasing auto-exposure; lock settings first.

**Reference:** [Week 1 lab](../site/labs/week-01.qmd)

#### Slide 23 · Exit ticket and summary

**Time:** 4 min

1. A 1280-pixel-wide image covers a 200 mm-wide field of view. How many pixels span a 0.5 mm rim?
2. A frame has a spike at 255 on the washer and a blurred rim. Which two setup changes come first?
3. Why does a side shadow sometimes produce a second connected component?
- Collect responses or discuss in pairs.
- Summary: **setup is the experiment**; field of view, focus, exposure, and lighting determine the evidence available to the decision.

## Optional appendix / deeper readings

Use only if there is time or students ask:

- **FPCV 1-1:** pinhole exposure example; tilted-lens/Scheimpflug; compound lens design; fisheye/catadioptric and mirror cameras; human eye accommodation.
- **FPCV 1-2:** human rods/cones and tristimulus curves; metamers/Young’s experiment; trichromatic mixing; single-shot assorted-pixel HDR; camera response calibration with a Macbeth chart.
- **FPCV 1-3:** continuous moment derivations; 6-connectivity/Jordan curve; sequential labeling/equivalence table; Euler-differential neighborhood classes; skeletonization examples.
- **FPCV 3-1 / 3-5:** radiometry/reflectance and active illumination, if you want more lighting depth than 1-1 through 1-3.

## Preparation notes

- Capture a small set of actual station frames for slides: sharp reference, defocus, clipping, glare, side shadow, overhead vs side lamp, histogram overlays.
- Have the reCamera and a spare cable ready; test the browser page and OpenCV capture before class.
- Preload `site/downloads/course-washers.png` and the hardware setup page as fallback.
- Keep the math to one board formula per concept: pixel scale, thin-lens law, f-number, blur-circle proportionality. The lab needs intuition and a checklist, not derivations.
- Decide before class whether slide 8/13/18 are included; the 90-minute version should cut them cleanly rather than rushing every slide.
