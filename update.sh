#!/bin/bash
apt update && apt -y full-upgrade && apt -y autoremove && apt -y clean all
