# macOS live tools (modified version)

This branch is a modified version of [hacksider/Deep-Live-Cam](https://github.com/hacksider/Deep-Live-Cam),
changed in December 2026 by [HypeUpErik](https://github.com/HypeUpErik) with the help of Claude Code.
It is not affiliated with the original project and is distributed under the same [AGPL-3.0 license](LICENSE).

## What it adds

- Real camera names on macOS instead of "Camera 0 / Camera 1".
- Live output published over [Syphon](https://syphon.github.io), so OBS receives it without capturing a window.
- The source face, camera, sharpness and mouth mask are restored on the next launch.
- `start.command` launches the app and starts Live with the last face and camera.
- `toggle.sh` starts or stops it in the background, for example from a Stream Deck key.
- A second click on Live while the models load no longer risks freezing the app.

## Setup

Follow the macOS installation in the [README](README.md), but clone this branch:

```bash
git clone -b mac-obs-live https://github.com/HypeUpErik/Deep-Live-Cam.git
```

Then, in the same virtual environment, install the Syphon dependencies:

```bash
pip install -r requirements-macos-extra.txt
```

Run the app once, pick a face and a camera, and click **Live**. After that, `start.command` does it for you.

## Use it in Teams, Zoom or Meet

1. In OBS, add a **Syphon Client** source and choose **Deep-Live-Cam**.
2. Click **Start Virtual Camera** in OBS.
3. Choose **OBS Virtual Camera** in your meeting app.

## Before you use it

Only use a face you have permission to use, and tell the people you are talking to that it is a deepfake.
The InsightFace models are [for non-commercial research purposes only](https://github.com/deepinsight/insightface#license).
