FROM cachyos/cachyos-v3:latest

# Setup Chaotic AUR keys
RUN pacman-key --recv-key 3056513887B78AEB --keyserver keyserver.ubuntu.com
RUN pacman-key --lsign-key 3056513887B78AEB

RUN sed -i '/^\[options\]$/a DisableSandbox' /etc/pacman.conf

# Install Chaotic AUR keyring and mirrorlist
RUN pacman -U --noconfirm 'https://cdn-mirror.chaotic.cx/chaotic-aur/chaotic-keyring.pkg.tar.zst'
RUN pacman -U --noconfirm 'https://cdn-mirror.chaotic.cx/chaotic-aur/chaotic-mirrorlist.pkg.tar.zst'

# Add Chaotic AUR repository to pacman.conf
RUN echo -e "\n[chaotic-aur]\nInclude = /etc/pacman.d/chaotic-mirrorlist" >> /etc/pacman.conf

# Update system and install CI tools
RUN pacman -Suy --noconfirm base-devel jq nodejs curl

# Cleanup
RUN pacman -Scc --noconfirm
