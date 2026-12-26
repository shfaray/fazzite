#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/43/x86_64/repoview/index.html&protocol=https&redirect=1

# Clash Verge Rev (installed straight from the upstream release asset)
dnf5 install -y https://github.com/clash-verge-rev/clash-verge-rev/releases/download/v2.6.0/Clash.Verge-2.6.0-1.x86_64.rpm

# Zerotier (official ZeroTier repository)
cat > /etc/yum.repos.d/zerotier.repo <<'EOF'
[zerotier]
name=ZeroTier, Inc. RPM Release Repository
baseurl=http://download.zerotier.com/redhat/fc/$releasever
enabled=1
gpgcheck=1
gpgkey=https://download.zerotier.com/contact%40zerotier.com.gpg
EOF
dnf5 install -y zerotier-one
systemctl enable zerotier-one

# Hibiki (Flatpak from custom remote)
flatpak remote-add --if-not-exists hibiki \
    https://shfaray.github.io/hibiki-flatpak/hibiki.flatpakrepo

flatpak install -y --noninteractive hibiki io.github.akkirrai1337.Hibiki

# Use a COPR Example:
#
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging

#### Example for enabling a System Unit File
