#!/bin/bash

set -ex

source /etc/os-release

locked_packages=(
    "gnome-shell${GNOME_SHELL_VERSION:+=$GNOME_SHELL_VERSION}"
    "mutter${MUTTER_VERSION:+=$MUTTER_VERSION}"
    "gjs${GJS_VERSION:+=$GJS_VERSION}"
    "gir1.2-vte-2.91${VTE_VERSION:+=$VTE_VERSION}"
    "gir1.2-vte-3.91${VTE_VERSION:+=$VTE_VERSION}"
)

packages=(
    "${locked_packages[@]}"
    gnome-session
    dbus-daemon
    dbus-user-session
    gdm3
    xvfb
    wl-clipboard
    gir1.2-handy-1
    meson
    lcov
    npm
    colorized-logs
    git
    curl
)

if [ "$ID" == ubuntu ]
then
    packages+=(ubuntu-desktop-minimal)
fi

export DEBIAN_FRONTEND=noninteractive

apt-get update -y
apt-get install -y --no-install-recommends "${packages[@]}"

for pkg in "${locked_packages[@]}"
do
    if [[ "$pkg" == *=* ]]
    then
        test "${pkg}" = "$(dpkg-query --showformat='${Package}=${Version}' --show "${pkg%=*}")"
    fi
done

apt-get clean
apt-get distclean
