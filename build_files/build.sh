#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

### Install packages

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

# Equibop (installed straight from the upstream release asset)
dnf5 install -y https://github.com/Equicord/Equibop/releases/download/v3.3.8/equibop-3.3.8.x86_64.rpm
