#!/usr/bin/env bash
# Builds the Nightjar OS live/installer ISO.
# Run on Debian 13 (trixie):  sudo ./build-nightjar.sh
set -euo pipefail

[[ $EUID -eq 0 ]] || { echo "Run with sudo."; exit 1; }

apt-get update
apt-get install -y live-build

mkdir -p nightjar-build
cd nightjar-build
lb clean

lb config \
  --distribution trixie \
  --archive-areas "main contrib non-free-firmware" \
  --debian-installer live \
  --image-name nightjar \
  --iso-volume NIGHTJAR \
  --bootappend-live "boot=live components hostname=nightjar"

# Packages
mkdir -p config/package-lists
cat > config/package-lists/nightjar.list.chroot <<'EOF'
task-xfce-desktop
firmware-linux
firmware-iwlwifi
cryptsetup
cryptsetup-initramfs
lvm2
ufw
apparmor
apparmor-utils
firejail
nmap
wireshark
tcpdump
git
curl
vim
python3
python3-venv
nodejs
npm
EOF

# Kernel and network hardening
mkdir -p config/includes.chroot/etc/sysctl.d
cat > config/includes.chroot/etc/sysctl.d/99-nightjar.conf <<'EOF'
kernel.kptr_restrict = 2
kernel.dmesg_restrict = 1
kernel.unprivileged_bpf_disabled = 1
kernel.yama.ptrace_scope = 1
net.core.bpf_jit_harden = 2
net.ipv4.conf.all.rp_filter = 1
net.ipv4.conf.all.accept_redirects = 0
net.ipv6.conf.all.accept_redirects = 0
net.ipv4.conf.all.send_redirects = 0
EOF

# Firewall on by default, plus branding
mkdir -p config/hooks/normal
cat > config/hooks/normal/0500-nightjar.hook.chroot <<'EOF'
#!/bin/sh
set -e
sed -i 's/^ENABLED=.*/ENABLED=yes/' /etc/ufw/ufw.conf
systemctl enable ufw
echo "Nightjar OS (based on Debian 13)" > /etc/issue
EOF
chmod +x config/hooks/normal/0500-nightjar.hook.chroot

lb build

echo "Done. ISO is in: $(pwd)"
ls -lh ./*.iso
