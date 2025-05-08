#!/bin/bash

#install arduino-cli

# Add the teensy to arduino
arduino-cli config init
arduino-cli config add board_manager.additional_urls "https://www.pjrc.com/teensy/td_156/package_teensy_index.json"
arduino-cli core install teensy:avr

# Install libraries
arduino-cli lib update-index
arduino-cli lib install HX711 fastled "ADS1119 Library"

# Linux requires UDEV rules for non-root users.
# https://www.pjrc.com/teensy/00-teensy.rules
# "teensy_reboot" program -> makefiles?
# install teensy_loader_cli

# HX711 -> load cells
# fastled -> LED controller
# ADS1119 -> current sensors