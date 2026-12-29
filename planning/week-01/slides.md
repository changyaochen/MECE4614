## 01 · Would you ship this tray?

**Industrial Machine Vision · Week 1 · Camera setup**

A washer belongs inside the marked pocket. You have one overhead camera and one movable lamp.

What must be visible before you can release the tray?

::: {.notes}
**2 min · Opening vote.** Hold up a tray with a washer just outside the pocket. Show only a tight crop of the washer first. Ask for a show of hands, then reveal the pocket boundary. Let a student who changed their vote identify the missing information. Keep this tray for the final check.

**Visual.** Reveal two crops of one frame. A physical washer on a sheet of paper and a card masking the pocket work just as well.
:::

## 02 · A washer can be present and still fail

| What is on the tray? | What should the station do? |
|---|---|
| One washer fully inside the pocket | Ship |
| Empty pocket | Review |
| Washer beside the pocket | Review |
| Glare hides the pocket boundary | ? |

What would you record as the physical truth for the last tray?

::: {.notes}
**4 min · Separate the part from the image.** Put a good tray under glare. Verify the actual placement in person before taking the picture. Its physical label is still “ship.” A cautious operator may send the ambiguous image to review. This is a false reject for that tray. A bad tray that ships is a false accept.

**Ask.** Who pays for each error? Keep both error types on the board. Return to them in the lab.
:::

## 03 · Follow one point on the rim

Lamp → metal surface → lens → sensor → digital frame → decision

1. Where does this point land?
2. What value does the camera report?
3. Can we distinguish it from the background?

::: {.notes}
**3 min · Road map.** Draw a side view of the bench. Follow one ray from the lamp to a point on the washer and a reflected ray toward the camera. Then follow the corresponding pixel through to the decision. Ask students to name one thing that could change the answer at each step.

**Reading.** FPCV 1-1, p. 1. The three questions connect image formation, sensing, and binary images.
:::

## 04 · Why does a raised washer look bigger?

For an ideal pinhole camera, a feature of width $w$ parallel to the image plane spans $n$ pixels.

$$n = f_x\,w/Z$$

Here $f_x$ is focal length in pixels and $Z$ is distance along the optical axis.

The camera is 300 mm above the part. Raise the part by 10 mm. What happens to its image width?

::: {.notes}
**4 min · Prediction.** Draw the two rays from the edges of the same washer at two heights. Use similar triangles. At unchanged camera settings the width ratio is 300/290, or about 1.034. A 100-pixel diameter becomes about 103.4 pixels. No material was added.

**Visual.** Use a side view with the original plane dashed. Label the working distance from the front of the lens to the part. In the projection model, Z is measured from the projection center, which may sit behind that front surface. Call out the difference between apparent size and focus. Save calibration for Week 5.

**Reading.** FPCV 1-1, pp. 2–5.
:::

## 05 · How many pixels span the rim?

**Frame resolution** is the saved image size, here 1,280 × 720 pixels. The **field of view** at the part plane is the area it covers, here 160 × 90 mm.

| Direction | Sampling density |
|---|---:|
| Across | 1,280 / 160 = 8 px/mm |
| Down | 720 / 90 = 8 px/mm |

How wide is a 0.5 mm rim in pixels? What if the field grows to 320 × 180 mm?

::: {.notes}
**6 min · Pair calculation.** Use the image actually delivered to the laptop. Assume a front-facing, flat target with negligible distortion. At this plane, 8 px/mm is equivalent to 0.125 mm/px. The rim spans about 4 pixels, then 2 at the wider field. Doubling both field dimensions quadruples the area.

**Visual.** Nest the two footprints on one tabletop sketch. Mark a margin for spotting misplaced parts. Draw the horizontal viewing angle $\theta$ and derive $W = 2Z\tan(\theta/2)$ from the half-triangle. With the same angular field, doubling Z doubles the covered width. A digital crop alone leaves the original samples across the rim unchanged. A pixel count alone cannot guarantee that two edges are distinguishable.

**Reading.** FPCV 1-1, pp. 4–5 and 11–12, and 1-2, pp. 6 and 9. The field dimensions are a classroom example.
:::

## 06 · Where should the rays meet?

For an ideal thin lens, focal length $f$, object distance $o$, and image distance $i$ satisfy

$$\frac{1}{f}=\frac{1}{o}+\frac{1}{i}$$

For a 50 mm lens and an object 300 mm away, where should the sensor be?

::: {.notes}
**4 min · Draw and solve.** Label the object distance o, image distance i, and focal length f. Solve for i = 60 mm. This example illustrates the lens law. It is unrelated to the specific lens fitted to the lab camera.

**Reveal.** Bring the object closer while keeping the lens and sensor fixed. The best image plane moves farther behind the lens. Draw the cone intersecting the sensor before its tip. The point now occupies a patch.

**Reading.** FPCV 1-1, pp. 9–11 and 13–14.
:::

## 07 · Which heights are still in focus?

**Depth of field** is the range of object distances that meet a chosen sharpness criterion. The **aperture** is the opening that admits light through the lens.

- At the nearest and farthest part heights, can you distinguish the inner and outer edges?
- If you could close the aperture, what else would change?

::: {.notes}
**5 min · Focus check.** Show equal-scale crops of a stationary washer at two heights. Ask students to point to each edge. A possible criterion is two distinguishable transitions along a line through the rim. A one-pixel blur circle is one modeling choice.

**Board.** The f-number is N = f/D for aperture diameter D. At fixed focus, a smaller opening reduces geometric defocus blur and admits less light. Excessive stopping down brings diffraction into play. With fixed optics, change working distance and check coverage again. Only demonstrate controls actually available on the unit.

**Reading.** FPCV 1-1, pp. 8–9 and 12–16.
:::

## 08 · Why does the corner look different?

Move a flat target from the center to a corner without changing its height.

| Observation | What would you check next? |
|---|---|
| The background darkens | An empty, evenly illuminated surface |
| Straight grid lines bow | A flat grid across the full frame |
| Only one side looks soft | Camera tilt and target height |

::: {.notes}
**Optional 5 min · Lens effects.** Use an empty mat and a printed grid. Rotate or move the light and compare. A gradient that follows the lamp points to illumination. A persistent falloff toward the corners warrants a vignetting check. Distortion changes geometry. Neither alone explains every soft edge.

**Reading.** FPCV 1-1, pp. 21–22.
:::

## 09 · What does a pixel measure?

Light arrives over a small area and a finite time.

Photons → collected charge → electrical signal → digital value

If two cameras deliver the same number of pixels, will they show the same detail?

::: {.notes}
**3 min · Sensor sketch.** Draw one photosite beneath a microlens. A single output pixel may include processing and information from neighboring sites. Return to the four-pixel rim. A blurred optical image can be sampled very densely and still show no distinct inner edge.

**Reading.** FPCV 1-2, pp. 6–9.
:::

## 10 · Can the washer move by a whole rim during one exposure?

A part moves at $v=100$ mm/s. The local sampling density is $s=8$ px/mm. The **exposure time** $t$ is how long the sensor collects light.

$$\text{smear in pixels} \approx v\,t\,s$$

Compare a **5 ms** exposure with a **1.25 ms** exposure.

::: {.notes}
**5 min · Worked example.** First convert milliseconds to seconds. The projected travel is 100 × 0.005 × 8 = 4 pixels, then 100 × 0.00125 × 8 = 1 pixel. Assume steady in-plane motion and local scale. Compare with the rim in slide 05. A frame rate tells us when frames arrive. Exposure time tells us how long each measurement integrates light.

**Ask.** How could we collect the same number of photons in one quarter of the time? At the same aperture, aim for four times the irradiance at the sensor, then check for glare. The motion calculation is a course application.

**Reading.** FPCV 1-2, pp. 10 and 20.
:::

## 11 · Why do identical shots differ?

In a shot-noise-limited measurement with mean count $Q$, the standard deviation is approximately $\sqrt{Q}$.

| Mean photoelectrons | Typical fluctuation | Relative fluctuation |
|---:|---:|---:|
| 100 | 10 | 10% |
| 400 | 20 | 5% |

Can increasing electronic gain, which amplifies the signal, produce the second row?

::: {.notes}
**4 min · Predict before revealing row two.** Collecting four times the light doubles the signal-to-noise ratio in this ideal model. Gain can increase the reported signal level, but it collects no extra photons. Note that read noise also matters in dim scenes.

**Visual.** Sketch two distributions with labeled axes in electron counts. Avoid treating compressed video intensities as electron counts.

**Reading.** FPCV 1-2, pp. 9–12.
:::

## 12 · Where does clipping matter?

**Clipping** maps different input levels to the same output limit. In an 8-bit image, the upper limit is 255.

```text
             mat    rim    hole
Frame A       86    255      92
Frame B      255    255      92
```

Which edge can you still find in each frame?

::: {.notes}
**4 min · Point to the lost contrast.** In A both boundaries have contrast. In B the outer transition from mat to rim is absent in the recorded values, while the inner edge remains. The value 255 is a warning to inspect the location. It does not establish that the sensor itself saturated.

**Visual.** Draw the two step profiles on the same axes. Separate sensor full-well capacity and noise floor from the range of the delivered file.

**Reading.** FPCV 1-2, pp. 12 and 20–22.
:::

## 13 · Does twice the exposure mean twice the pixel value?

**Prediction.** Double the exposure time on a static gray patch. A stored value of 80 becomes …?

Light collection → color sampling → gain and processing → output value

::: {.notes}
**Optional 5 min · Color and response.** Sketch a Bayer mosaic and one nonlinear response curve. A fixed scene and aperture give about twice the expected collected charge within the linear range. Demosaicing, automatic settings, tone mapping and clipping can affect the delivered value. We cannot infer 160 from 80 alone.

**Ask.** How could you check repeatability? Keep the scene and light fixed and sample the same patch in several saved frames. Record the state of any automatic controls.

**Reading.** FPCV 1-2, pp. 8 and 19–21.
:::

## 14 · Two images, one histogram

A **histogram** counts pixels at each intensity. Each `#` is a dark pixel at 40. Each dot is a light pixel at 200.

```text
     A          B
   .....      ##...
   .###.      ##...
   .#.#.      .....
   .###.      ...##
   .....      ...##
```

Draw the two histograms. Which scene contains a closed ring?

::: {.notes}
**6 min · Think, pair, vote.** Give students the grids before drawing the histograms. Each has 8 dark and 17 light pixels. Their histograms coincide. Only A has a ring. If time permits, ask students to name another statistic that could be identical. Keep both grids on the board for slide 17.

**Connection to exposure.** A whole-frame histogram cannot say where the bright pixels fell. Inspect a crop and a profile through the rim before choosing the lamp setting. In a photograph, a peak may belong to the mat or the pocket markings.

**Reading.** FPCV 1-3, pp. 1–3. The paired grids are a course exercise.
:::

## 15 · Move only the light

Keep the washer and camera still. Predict where the glare and shadow will move.

| View | Lamp | Inspect |
|---|---|---|
| A | High, near the camera | Reflection on the rim |
| B | Low, from the side | Shadow across the pocket |
| A again | Back near the first position | Has the appearance returned? |

::: {.notes}
**8 min · Live demonstration.** Use a preconnected instructor station. Start with an empty reference and a loaded tray. Ask for predictions before moving the lamp. Save a reference for each lighting condition and compare the same crop at full size. If controls are available, hold exposure and gain constant. Otherwise note automatic adjustments and treat the result as a comparison of the whole system.

**Explain.** The metal can reflect an image of the source toward the lens. A broader diffused source changes the highlight. A low lamp can cast a shadow that touches the washer. Test the result against the two rim edges and the pocket boundary. Backlighting is a useful alternative for a silhouette when a translucent support is available.

**Reading.** FPCV 1-3, pp. 2–3, illustrates backlighting. The overhead and side-light experiment uses our station.
:::

## 16 · Can one threshold separate metal from mat?

For a dark washer on a light mat, the **binary mask** assigns 1 to pixels with intensity $I < T$ and 0 to the rest.

| Illustrative values | Rim | Background |
|---|---:|---:|
| A | 40–80 | 165–220 |
| B | 40–210 | 75–220 |

Try $T=120$. What will the mask miss? What will it include by mistake?

::: {.notes}
**6 min · Make the two errors visible.** In A the threshold separates both ranges. In B a glint at 210 vanishes from the mask and a shadow at 75 becomes foreground. Ask for a different single threshold that would guarantee correct classification over both ranges. There is none. Ask which physical adjustment might restore separation.

**Visual.** Overlay the intervals and a movable threshold on a 0–255 axis. Use the bundled three-washer image only as an ideal binary reference. The numerical examples here are invented for teaching. Week 2 implements the rule in OpenCV.

**Reading.** FPCV 1-3, pp. 1–3. The choice of dark foreground is deliberate.
:::

## 17 · Same area, same center, different parts

```text
     A          B
   .....      ##...
   .###.      ##...
   .#.#.      .....
   .###.      ...##
   .....      ...##
```

For each mask, find the foreground area, center of area, number of connected pieces, and number of holes.

Would you place a suction cup at the centroid of A?

::: {.notes}
**5 min · Reveal one quantity at a time.** Index rows and columns from 1. Both masks have area 8 and centroid (3, 3). The centroid is the mean location of foreground pixels and can lie in empty space. A has one piece and one hole. B has two pieces and no holes. Either 4- or 8-connected foreground gives the same component counts here.

**Mechanical connection.** A ring's center can locate its bore even though a suction cup might not seal there. Ask whether rotating a perfectly circular washer produces a unique observable angle. Save labeling algorithms and morphology for subsequent labs.

**Reading.** FPCV 1-3, pp. 4–5, 9–11 and 15.
:::

## 18 · What could a one-pixel edit destroy?

Fill the center pixel in A. Then remove it again and erase the top middle pixel of the ring.

- Which change turns the washer into a disk?
- Which opens a path from the hole to the outside?
- Can counting foreground pieces alone tell the difference?

::: {.notes}
**Optional 5 min · Topology.** Use 8-connected foreground and 4-connected background. A has one component and one enclosed background region. Filling the center removes the hole. Cutting the top middle of the original ring also removes the enclosed hole. All three masks have one foreground component.

**Challenge.** Euler number is components minus holes. An empty mask and one intact washer both give zero. Dilation can bridge a gap or fill a hole. Erosion can break a thin connection. Preview why a cleanup rule needs a task-specific check.

**Reading.** FPCV 1-3, pp. 10–12 and 15–18.
:::

## 19 · What would you change first?

| Observed at the station | Your first test |
|---|---|
| The stationary washer and ruler both look soft | ? |
| Only moving parts leave streaks | ? |
| A bright patch follows the lamp | ? |
| One part produces two dark regions | ? |

Choose **one** change. Predict what should happen if you are right.

::: {.notes}
**4 min · Four rapid diagnoses.** For a stationary target, steady the mount and test focus at the part plane. For streaks, shorten exposure if available or slow the motion. For a moving highlight, redirect or diffuse the light. For two regions, inspect the image and mask together for a separated shadow or an interrupted rim. Each diagnosis is a hypothesis. Ask which result would refute it.

**Visual.** Use actual failure crops when available. Until then, the observations in the table support a discussion without claiming a station result.
:::

## 20 · Would you sign off on this setup?

You need to see the pocket, a misplaced washer beside it, and a 0.5 mm rim.

| Candidate | Coverage at 1,280 × 720 | Observation |
|---|---|---|
| A | 160 × 90 mm | Both rims sharp. Part of the inspection area is cropped. |
| B | 320 × 180 mm | Everything fits. Glare obscures an edge. |

Choose a starting point, change one thing, and describe the image you need to see next.

::: {.notes}
**7 min · Design review in pairs.** Both candidates fail a stated requirement. One reasonable route starts at B and moves the lamp, then checks whether the two-pixel rim is distinguishable at several positions. Another widens A just enough for the missing margin and rechecks the rim. Ask pairs to defend the smallest change they would try.

**Close the loop.** Revisit slide 01. Students should now ask for the complete pocket, enough detail across the rim, and separation under both lights. Put the station checklist on the bench before the break.
:::

## 21 · Save the first live frame

1. Stabilize the camera over the pocket and connect the USB data cable.
2. Open the camera page and use the stream address supplied at your station.
3. Save a frame using the [hardware setup guide](../../site/setup/hardware.qmd).
4. At full size, point out the inner edge, outer edge, and pocket boundary.

::: {.notes}
**5 min · Guided setup.** Start from an assembled station. Demonstrate the course capture command with a fresh filename. Read the actual output dimensions aloud. Avoid changing several settings at once. Give a team with a connection problem a prepared frame pair while the connection is checked.

**Check.** Software setup used a static PNG. This is the first live camera capture. A browser preview alone cannot confirm the saved file.
:::

## 22 · Give the next operator enough to repeat the shot

- Record station ID, frame dimensions, camera position, and lamp direction.
- Save the empty pocket and a loaded tray under each light.
- Record the physical label before looking at the image.

Which detail would you need to reproduce a failure next week?

::: {.notes}
**3 min · Guided labeling.** Mark the tray orientation and identify the two lamp positions. Start with one empty reference and one physical label. Complete the remaining captures in the exercise. Use unique frame IDs and keep the labels separate from the images shown to the evaluator. Record automatic settings as automatic where appropriate.
:::

## 23 · Before you start the blind trial

1. A 1,280-pixel frame covers 200 mm. How many pixels span a 0.5 mm rim?
2. The lamp moves. The washer stays put. Why might its mask change?
3. What will you keep fixed while testing your rule?

**Next** · [Can a camera tell whether a kit is complete?](../../site/labs/week-01.qmd)

::: {.notes}
**2 min · Check for understanding.** Answers are 3.2 pixels, a change in reflected light or shadow that moves intensities across a threshold, and a frozen human decision rule with the camera held fixed. Keep the lamp fixed within each lighting condition. Ask each team to save a difficult frame for Week 2.

The Week 1 lab uses a human evaluator. The next step is to specify a rule that another person can apply to an image without seeing the physical label.
:::
