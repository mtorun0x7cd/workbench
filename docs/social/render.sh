#!/bin/sh
# SPDX-FileCopyrightText: 2026 Mert Torun
# SPDX-License-Identifier: MIT
#
# Writes docs/social/social-card.png (1280 x 640) from social-card.svg with
# rsvg-convert (librsvg).
set -eu
cd "$(dirname "$0")"
rsvg-convert --width 1280 --height 640 --background-color '#FFFFFF' \
    --output social-card.png social-card.svg
