#!/usr/bin/env bash

set -oue pipefail

# Fedora 45+ ships package-provided repo files in /usr/share/dnf5/repos.d
# instead of /etc/yum.repos.d, so clean up both locations.
for REPO_DIR in /etc/yum.repos.d /usr/share/dnf5/repos.d; do
    rm -f "$REPO_DIR"/negativo17-fedora-nvidia.repo
    rm -f "$REPO_DIR"/negativo17-fedora-multimedia.repo
    rm -f "$REPO_DIR"/negativo17-fedora-nvidia-lts.repo
    rm -f "$REPO_DIR"/fedora-negativo17.repo
    rm -f "$REPO_DIR"/eyecantcu-supergfxctl.repo
    rm -f "$REPO_DIR"/_copr_ublue-os-akmods.repo
    rm -f "$REPO_DIR"/rpmfusion-nonfree-nvidia-driver.repo
    rm -f "$REPO_DIR"/rpmfusion-nonfree-nvidia-driver.repo.rpmsave
    rm -f "$REPO_DIR"/nvidia-container-toolkit.repo
    rm -f "$REPO_DIR"/fedora-cisco-openh264.repo
done
