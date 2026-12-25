# Equipment plan for 30 students

Equip ten teams of three with identical tabletop inspection stations. Pilot one complete station first and count it toward the ten. Keep an eleventh camera as the instructor unit and classroom spare.

## Purchasing estimate in USD

| Item | Quantity | Unit budget | Extended |
|---|---:|---:|---:|
| Seeed reCamera 2002 8GB, complete wired camera, SKU 102991894 | 11 | $79.90 | $878.90 |
| Overhead clamp arm with compatible camera bracket or adapter | 10 | $40 | $400 |
| Movable LED desk lamp with power supply and diffuser material | 10 | $20 | $200 |
| Station kit: matte inspection surface, printed origin/axes/grid mat, rigid checkerboard, ruler, mixed sample parts, markers/tape/stickers, neutral reference card, tray | 10 kits | $28 | $280 |
| Digital caliper for independent measurement truth | 10 | $18 | $180 |
| Riser block set with two or three known heights | 10 sets | $4 | $40 |
| Laptop port adapters and spare USB data cables | 1 pool | $60 | $60 |
| **Equipment subtotal** | | | **$2,038.90** |
| **Available for freight, tax, duties and price changes** | | | **$211.10** |
| **Estimated total** | | | **$2,250.00** |

The camera price is a manufacturer listing reviewed December 1, 2026. The remaining amounts are purchasing allowances. Verify delivered price and availability for eleven units. The complete camera includes a USB-C cable. The base model uses wired USB networking. [Camera listing and package contents](https://www.seeedstudio.com/reCamera-2002-8GB-p-6251.html) · [Setup guide](https://wiki.seeedstudio.com/recamera_getting_started/)

Each station kit should contain the matte inspection surface with a printed origin, x/y axes, measured grid and removable line; a rigid printed checkerboard; a steel ruler; mixed sample parts including washers, nuts, bolts, duplicates and near-tolerance sizes; markers, gaffer tape and stickers; a neutral reference card; and a shallow tray or pocket. Print mats and checkerboards in-house if possible. Check the checkerboard's actual square spacing with the ruler or caliper before calibration. Use the digital caliper for independent part measurements, and the riser blocks for the raised-part/parallax tests in Labs 2 and 4.

Pilot-dependent purchases are not included in the subtotal:

| Item | Quantity | Budget | Buy only if |
|---|---:|---:|---|
| Linux x86_64 Docker conversion host for ONNX → `cvimodel` | 1 | $0–$350 | No existing lab PC or cloud VM can run the conversion Docker image |
| Power strips or extension cords | up to 10 | $0–$80 | benches do not have enough outlets for a laptop and lamp per station |
| Backup camera mount or bench adapter | 1–2 | $0–$100 | the clamp does not fit the actual bench lip or cannot hold calibration |
| Close-up optics or alternate mount height | TBD | TBD | the camera's minimum focus distance cannot cover the tray at a practical mounting height |

The SmallRig 3726 from the equipment notes is a candidate for the overhead arm. Its 11-inch arm has a 1/4-inch-20 screw and its clamp opens 15–54 mm. Measure the actual bench lip and verify that the camera bracket mates securely, the whole tray fits in focus, and the arm holds calibration after students move the light. The $40 allowance includes the adapter. [SmallRig specifications](https://static.smallrig.com/mall/img/public/myw13hfuyj-1747622255228_.pdf) · [Equipment research notes](https://docs.google.com/document/d/1BywnBqj5Xvly6d0Xbz13Otxi6OKYqZufm14QwbIH-IQ/edit?usp=sharing)

## How the same station serves the semester

- **Weeks 1–7.** Start with a camera-only video stream over USB networking. Decode it on the laptop with OpenCV, save original frames, and use the same parts for segmentation, contour measurement and planar calibration. Check a printed target's actual spacing with the ruler or caliper, and measure part truth independently with the caliper. Treat lamp placement as station initialization: set it to a coarse overhead/central or side/grazing condition, log a coarse descriptor, and save an illumination reference frame. Keep the lamp fixed within a capture block; do not assume exact repeatability between sessions. [Seeed streaming example](https://wiki.seeedstudio.com/rtsp_to_webrtc_with_recamera/)
- **Weeks 8–10.** Label the team's captures and fine-tune a small YOLO detector on the laptop. Export the model, calibrate INT8 with representative training images and compile a camera-compatible model on the shared Linux/Docker conversion host (or an existing lab machine/cloud). Run inference on the camera. Compare errors on the same held-out images and report live end-to-end response time separately. Provide a precompiled reference detector so every team can exercise deployment during the lab even if a training or conversion job runs long. [Seeed conversion and deployment guide](https://wiki.seeedstudio.com/model_conversion_guide/)
- **Weeks 11–14.** Use detections to count parts crossing a line and map a centroid to a planar pick location. Verify the predicted point on the measured grid with a marker or sticker. A monocular camera supports this exercise when parts lie on the calibrated plane. Vary part height with the riser blocks to demonstrate the limitation.

Across successive lab sessions, rotate who assembles and initializes the station, who writes or runs the processing code, and who prepares check samples and scores predictions. Give each student a turn at each role.

## Pilot before the class order

On representative Windows and macOS laptops, time setup from plugging in the camera to saving an overlay-free frame from Python. Measure the actual bench lip and confirm the clamp arm fits; refit the bracket and repeat. Mount the camera on the teaching bench and measure the smallest washer at the center and corners, including on a riser; verify working distance, focus and that the whole tray fits in view. Check the printed checkerboard/grid spacing with the ruler and caliper, and confirm the chosen mounting height meets the camera's minimum focus distance. Check bench outlets and whether power strips are needed. Finally, exercise the full conversion workflow on the chosen Linux host, load one custom compiled detector, observe detections with laptop inference stopped, and record errors and latency. These checks cover the teaching tasks that a vendor dashboard demo leaves untested.
