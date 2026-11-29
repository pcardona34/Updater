#!/bin/bash

#################################################
### Updater Unit Script
# (c) 2026 Agnostep Applications
# Author: Patrick Cardona
#
# Do not remove: this script is used by Updater.app
##################################################

### IMPORTANT ###
# This script must run with setuid sticky bit.
# If not, it will fail.

# We get package name
if [ -n "$1" ];then
    PNAME="$1"
else
    exit 1
fi

echo $PNAME

### We expect a package manager
### Debian ?
which -s apt-get

if [ $? -eq 0 ];then
	### We do not use --upgrade-only option to allow new packages too
	sudo apt-get --yes install ${PNAME}
	exit 0
else
	echo "No package manager found."
	exit 1
fi

# Uncomment below for test purpose only
#sleep 10
