#!/usr/bin/env bash
set -euo pipefail

python -m pip install --upgrade pip
python -m pip install -r <(grep -Ev '^(face-recognition|dlib)==' requirements.txt
python -m pip install 'setuptools<81' dlib-bin==19.24.6 face-recognition-models==0.3.0 Pillow
python -m pip install --no-deps face-recognition==1.3.0
