#!/usr/bin/env bash

#!/usr/bin/env bash

# SPDX-License-Identifier: BSD-3-Clause
# Copyright 2026 <Nitrux Latinoamericana S.C. <hello@nxos.org>>


# -- Exit on errors.

set -euo pipefail


# -- Check if running as root.

if [ "$EUID" -ne 0 ]; then
    APT_COMMAND="sudo apt"
else
    APT_COMMAND="apt"
fi


# -- Install build packages.

$APT_COMMAND update -q
$APT_COMMAND install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    cmake \
    curl \
    dpkg-dev \
    extra-cmake-modules \
    gettext \
    gnupg2 \
    libkexiv2qt6-dev \
    libkf6archive-dev \
    libkf6calendarcore-dev \
    libkf6config-dev \
    libkf6coreaddons-dev \
    libkf6filemetadata-dev \
    libkf6guiaddons-dev \
    libkf6i18n-dev \
    libkf6iconthemes-dev \
    libkf6kio-dev \
    libkf6notifications-dev \
    libkf6pty-dev \
    libkf6syntaxhighlighting-dev \
    libkf6windowsystem-dev \
    libpoppler-private-dev \
    libpoppler-qt6-dev \
    libsecret-1-dev \
    libxcb-icccm4-dev \
    libxcb-shape0-dev \
    libxkbcommon-dev \
    pkg-config \
    qt6-5compat-dev \
    qt6-base-dev \
    qt6-base-dev-tools \
    qt6-base-private-dev \
    qt6-declarative-dev \
    qt6-multimedia-dev \
    qt6-positioning-dev \
    qt6-svg-dev \
    qt6-wayland-dev \
    qt6-wayland-private-dev \
    zlib1g-dev \
    qml6-module-qtcore \
    qml6-module-qtlocation \
    qml6-module-qtpositioning \
    qml6-module-qtqml \
    qml6-module-qtqml-models \
    qml6-module-qtqml-workerscript \
    qml6-module-qtquick \
    qml6-module-qtquick-controls \
    qml6-module-qtquick-effects \
    qml6-module-qtquick-layouts \
    qml6-module-qtquick-templates \
    qml6-module-qtquick-window


# -- Add package from our repository.

mkdir -p /etc/apt/keyrings

curl -fsSL https://packagecloud.io/nitrux/mauikit/gpgkey | gpg --dearmor -o /etc/apt/keyrings/nitrux-mauikit.gpg

cat <<EOF > /etc/apt/sources.list.d/nitrux-mauikit.sources
Types: deb
Description: Nitrux MauiKit Repo
URIs: https://packagecloud.io/nitrux/mauikit/debian/
Suites: duke
Components: main
Signed-By: /etc/apt/keyrings/nitrux-mauikit.gpg
Enabled: yes
EOF

$APT_COMMAND update -q
$APT_COMMAND install -y --no-install-recommends \
    mauikit \
    mauikit-accounts \
    mauikit-archiver \
    mauikit-audio \
    mauikit-calendar \
    mauikit-documents \
    mauikit-filebrowsing \
    mauikit-imagetools \
    mauikit-terminal \
    mauikit-texteditor
