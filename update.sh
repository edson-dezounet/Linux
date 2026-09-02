#!/bin/bash
# Debian e derivados
apt update && apt -y full-upgrade && apt -y autoremove && apt -y clean all

# RedHat e derivados
dnf -y upgrade && dnf -y autoremove && dnf -y clean all
