#!/bin/bash

set -ouex pipefail


# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/43/x86_64/repoview/index.html&protocol=https&redirect=1

# Standard Fedora packages
dnf5 install -y \
    niri \
    kitty

# DMS via upstream COPR (Fedora's DankMaterialShell is stuck at 1.4.4,
# whose lock screen breaks fingerprint auth; fixed upstream in 1.4.5).
# Unpinned: each rebuild takes the latest dms from the COPR.
# The COPR moved from avengemedia/dms to duxlabs/dms (`dms migrate dux`).
# Disabling it also disables the duxlabs/dux-repo coprdep repo that supplies
# quickshell and dux-qt-runtime (needed by dms 2.2.x).
dnf5 -y copr enable duxlabs/dms
# matugen is only a weak dep of dms, and without it DMS hides its app and
# browser theming settings, so install it explicitly.
dnf5 install -y \
    dms \
    matugen
dnf5 -y copr disable duxlabs/dms

# Hyprland via COPR
dnf5 -y copr enable sdegler/hyprland
dnf5 install -y \
    hyprland \
    xdg-desktop-portal-hyprland \
    hyprpolkitagent \
    hyprland-guiutils
dnf5 -y copr disable sdegler/hyprland

# Ghostty via COPR
dnf5 -y copr enable scottames/ghostty
dnf5 install -y ghostty
dnf5 -y copr disable scottames/ghostty


# Use a COPR Example:
#
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging

#### Example for enabling a System Unit File

systemctl enable podman.socket
