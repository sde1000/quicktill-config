#!/bin/bash

# This script is invoked by systemd prior to starting uwsgi
# The current working directory will be $HOME/web/
# DJANGO_SETTINGS_MODULE will already be set

set -e

if [ "${DJANGO_SETTINGS_MODULE}" = "" ]; then
    echo DJANGO_SETTINGS_MODULE is not set
    exit 1
fi

~/.local/bin/tillweb collectstatic --no-input
~/.local/bin/tillweb migrate
