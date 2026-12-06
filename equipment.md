# Equipment plan for 30 students

Equip ten teams of three with identical tabletop inspection stations. Pilot one complete station first and count it toward the ten. Keep an eleventh camera as the instructor unit and classroom spare.

## Purchasing estimate in USD

| Item | Quantity | Unit budget | Extended |
|---|---:|---:|---:|
| Seeed reCamera 2002 8GB, complete wired camera, SKU 102991894 | 11 | $79.90 | $878.90 |
| Overhead clamp arm with compatible camera bracket or adapter | 10 | $40 | $400 |
| Movable LED desk lamp with power supply and diffuser material | 10 | $20 | $200 |
| Matte inspection surface, rigid printed checkerboard, ruler, washers and sample parts | 10 kits | $12 | $120 |
| Laptop port adapters and spare USB data cables | 1 pool | $60 | $60 |
| **Equipment subtotal** | | | **$1,658.90** |
| **Available for freight, tax, duties and price changes** | | | **$341.10** |

The camera price is a manufacturer listing reviewed December 1, 2026. The remaining amounts are purchasing allowances. Verify delivered price and availability for eleven units. The complete camera includes a USB-C cable. The base model uses wired USB networking. [Camera listing and package contents](https://www.seeedstudio.com/reCamera-2002-8GB-p-6251.html) · [Setup guide](https://wiki.seeedstudio.com/recamera_getting_started/)

The SmallRig 3726 from the equipment notes is a candidate for the overhead arm. Its 11-inch arm has a 1/4-inch-20 screw and its clamp opens 15–54 mm. Measure the actual bench lip and verify that the camera bracket mates securely, the whole tray fits in focus, and the arm holds calibration after students move the light. The $40 allowance includes the adapter. [SmallRig specifications](https://static.smallrig.com/mall/img/public/myw13hfuyj-1747622255228_.pdf) · [Equipment research notes](https://docs.google.com/document/d/1BywnBqj5Xvly6d0Xbz13Otxi6OKYqZufm14QwbIH-IQ/edit?usp=sharing)

## How the same station serves the semester

- **Weeks 1–7.** Start with a camera-only video stream over USB networking. Decode it on the laptop with OpenCV, save original frames, and use the same parts for segmentation, contour measurement and planar calibration. Check a printed target's actual spacing with the ruler. Move the lamp independently to create repeatable glare and shadow. [Seeed streaming example](https://wiki.seeedstudio.com/rtsp_to_webrtc_with_recamera/)
- **Weeks 8–10.** Label the team's captures and fine-tune a small YOLO detector on the laptop. Export the model, calibrate INT8 with representative training images and compile a camera-compatible model. Run inference on the camera. Compare errors on the same held-out images and report live end-to-end response time separately. Provide a precompiled reference detector so every team can exercise deployment during the lab even if a training or conversion job runs long. [Seeed conversion and deployment guide](https://wiki.seeedstudio.com/model_conversion_guide/)
- **Weeks 11–14.** Use detections to count parts crossing a line and map a centroid to a planar pick location. Verify the predicted point on a measured grid. A monocular camera supports this exercise when parts lie on the calibrated plane. Vary part height to demonstrate the limitation.

Across three successive trials, rotate who positions the camera and light, who writes or runs the processing code, and who stages blind samples and scores predictions. Give each student a turn at each role.

## Pilot before the class order

On representative Windows and macOS laptops, time setup from plugging in the camera to saving an overlay-free frame from Python. Mount the camera on an actual teaching bench and measure the smallest washer at the center and corners. Refit the bracket and repeat. Finally, load one custom compiled detector, observe detections with laptop inference stopped, and record errors and latency. These checks cover the teaching tasks that a vendor dashboard demo leaves untested.
