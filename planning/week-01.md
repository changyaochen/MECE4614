# Week 1 · Can a camera tell whether a kit is complete?

## Student brief

A packing station ships a tray with a washer in a marked pocket. A missing washer should send the tray to manual review. Your task is to specify what a camera must observe, make a first decision rule, and find a condition under which that rule fails. At your three-person station, use the mounted camera, a laptop, a washer or similar small part, paper, and a movable light. Draw a pocket on the paper and record which object you use.

By the end of the session you should be able to draw the path from a physical part to a station action, distinguish inspection from recognition and tracking, and use a held-out trial to qualify a claim about performance.

## Lecture guide · 150 minutes

| Minutes | Instructor move | Student work |
|---|---|---|
| 0–20 | Show a filled tray, an empty tray, and an empty tray with a washer beside the pocket. Ask which should ship. | Write an acceptance rule. Exchange it with a partner and test all three cases. |
| 20–45 | Follow one tray from arrival through lighting, exposure, image capture, region selection, decision, and routing. | Annotate the diagram with one assumption at each step. Identify where a late but correct decision becomes unusable. |
| 45–70 | Change the question from “Is the pocket filled?” to “Which part is present?” and then “Is this the same tray as in the last frame?” | Specify the output and ground truth for inspection, recognition, and tracking. Explain why one photograph cannot establish identity across frames. |
| 70–95 | Move the light across a stationary washer. Ask students to predict the change before moving it. | Sketch the expected appearance of the rim, central hole, and shadow. Identify which features remain visible. |
| 95–120 | Trace how an OpenCV program could crop a pocket and measure a feature. Contrast this with using labeled images to train a detector in PyTorch. | Sketch inputs and outputs for both approaches. Identify one failure that a new camera position could fix. |
| 120–150 | Work through the routing deadline below. Then ask whether a fast decision is sufficient to release a tray. | Compute the budget, propose a late-frame policy, and specify evidence needed before commissioning. |

**Worked example.** At 0.4 m/s, a tray covers the 0.12 m between trigger and diverter in 300 ms. If actuation takes 80 ms and the controller reserves 40 ms for timing variation, capture through decision has 180 ms. A 60 ms inference benchmark measures only one part of that interval. Ask students where they would start and stop the clock and how they would detect a result associated with the wrong tray.

## Lab · 60 minutes

1. **Set up and label (10 min).** Fix the camera above the pocket. Open the configured stream on the laptop and save a frame with OpenCV. Mark the tray orientation. Define “ship” as one washer wholly inside the pocket. Label each scene by physical inspection before capture.
2. **Develop a rule (15 min).** Capture four development images, two ship and two review. Include an empty pocket with a washer beside it. Write a rule another team can execute on a still image, such as checking whether both the inner and outer rims are visible within the pocket. Specify what to do with ambiguous images. A human executing this rule is the first baseline.
3. **Run a blind trial (20 min).** Freeze the rule. Have one partner stage and label 12 fresh scenes, three for each combination of lighting (overhead or side) and true action (ship or review). Reposition the tray between shots. Have another partner apply the rule in shuffled order without seeing the labels. Rotate camera operator, rule evaluator, and scene stager after every four scenes. Record image ID, lighting, true action, predicted action, and reason.
4. **Debrief (15 min).** Count how often a review tray shipped and how often a good tray went to review. Report both counts with their respective denominators, overall and by lighting. Pick a failure or borderline image, propose a single physical change, and predict which error it should reduce. Save the original images for Week 2.

**Hand in for discussion.** One page containing the frozen rule, a labeled station diagram, the results table, and a pair of images supporting your proposed change. Explain one limit on generalizing from a single part and a single station.

## Instructor debrief

If one of six review trays ships and two of six good trays go to review, the false-accept rate is 1/6 and the false-reject rate is 2/6. Ask which error causes a customer escape and which consumes operator time. If all trials succeed, ask what the twelve trials left untested and invite another team to stage that case. Keep failures from the blind trial available for diagnosis. Evaluate any revised rule on fresh captures.
