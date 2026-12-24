# MECE E4900E · Industrial Machine Vision

Spring 2027 · Changyao Chen · 3 points · 2.5 hours of lecture and 1 hour of lab per week

Students design, test, and deploy vision systems for inspection and robotics. The course assumes Python programming, introductory calculus, and linear algebra. Prior industrial automation experience, such as MECE E4613, is recommended. The weekly topics and assessment weights below follow the [May 15 course proposal](https://docs.google.com/document/d/1OWmDWwbJHhRfSmgtdonRUyeijFgivjeXScBFPI7HE5c/edit?tab=t.0).

## Course website

The student-facing Quarto project lives in [site/](site/). Run the following commands from this directory with Quarto installed.

```sh
quarto preview site
quarto render site
```

The render produces HTML in `site/_site/`. Edit the `.qmd` files in `site/` for student-facing updates. The course map below records the original planning outline.

### Student Python environment

The [setup page](site/setup.qmd) contains the installation commands for macOS, Windows and Linux. The installers, `site/setup.sh` and `site/setup.ps1`, are published at the root of the course website. Both fetch the same `pyproject.toml` and `uv.lock` from its `downloads/` directory. To change package versions, edit `site/downloads/pyproject.toml` and regenerate the lockfile with `uv lock --directory site/downloads`. The installers pin uv to a tested release. Update its version in both scripts together and rerun the setup workflow when upgrading uv. The setup workflow exercises the hosted installers on all three operating systems and verifies that rerunning setup updates the camera check while preserving student files.

To test locally before publication, run `bash site/setup.sh` from the repository root on macOS or Linux, or execute `site/setup.ps1` from PowerShell on Windows. When run from the checkout, the installer uses the adjacent `site/downloads/` directory. Set `IMV_HOME` to a separate course folder for an isolated test.

### Publish with GitHub Pages

The [publishing workflow](.github/workflows/publish.yml) runs when changes to `site/` or the workflow reach `master`. Quarto renders `site/` and pushes the generated files to the root of `gh-pages`. Edit the source files on a feature branch and open a pull request against `master`. The next publish replaces the generated files.

For initial setup, the remote `gh-pages` branch must exist before the workflow runs. If GitHub does not select it automatically, open **Settings → Pages → Build and deployment** and choose **Deploy from a branch → gh-pages → / (root)**. The published site can be public even when the source repository is private.

To publish manually, open **Actions → Publish Quarto site → Run workflow** and select `master`.

## Renaming the course

The website builds from `site/` with relative links, so the checkout directory and GitHub repository can be renamed independently of the course materials. If the course number changes, update the title in this README, the site title and footer in `site/_quarto.yml`, and the subtitle in `site/index.qmd`. After renaming the GitHub repository, update the local Git remote, the installer URLs in `site/setup.qmd`, the default download URLs in `site/setup.sh` and `site/setup.ps1`, and any published site links.

## Course map

The third column proposes evidence students can produce each week. Start with the [opening lesson and lab](planning/week-01.md).

| Week | Topic | Suggested evidence of learning |
|---|---|---|
| 1 | Machine-vision workflow | Define an inspection decision and demonstrate how lighting changes its reliability. |
| 2 | Images as data | Lab 1. Compare intensity distributions and document what a filter does to a small feature. |
| 3 | Segmentation | Lab 2. Evaluate a mask and component count under two illumination conditions. |
| 4 | Edges and geometric measurement | Lab 3. Estimate diameter in pixels and quantify sensitivity to edge selection. |
| 5 | Camera setup and calibration | Lab 4. Convert pixels to millimeters and check error on an independently measured part. |
| 6 | Classical industrial workflows | Combine localization, measurement, and pass/fail logic into a baseline. |
| 7 | Classical vision midterm | Demonstrate the baseline on unseen parts and explain one failure. |
| 8 | Learning-based methods | Write an annotation guide and split data by physical part or acquisition run. |
| 9 | YOLO detection | Fine-tune a detector and choose an operating threshold using validation data. |
| 10 | Deployment and performance | Compare detector accuracy and end-to-end latency before and after export on a named device. |
| 11 | Tracking and scene logic | Count crossings and diagnose a missed or duplicated event. |
| 12 | Vision for manipulation | Estimate a pick location and specify recovery when the target is occluded. |
| 13 | Capstone design review | Present an unresolved failure, evidence for its cause, and a testable revision. |
| 14 | Final demonstrations | Defend an end-to-end system using held-out results, timing measurements, and failure examples. |

## Assessment

| Component | Weight |
|---|---:|
| Four foundational labs | 20% |
| Classical vision midterm project | 25% |
| YOLO implementation project | 20% |
| Final capstone and industry presentation | 25% |
| Participation and code reviews | 10% |

The [equipment plan](planning/equipment.md) proposes ten mounted camera stations for 30 students, with laptop-based OpenCV processing and a deployment lab on the camera itself. Caper AI and Dyna Robotics are prospective contributors. The opening activity can run with a phone or webcam.
