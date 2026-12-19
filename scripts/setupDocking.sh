#!/bin/bash
source /etc/bash.bashrc
echo 255 | sudo tee  /sys/class/backlight/amdgpu_bl0//brightness
sudo /home/$USER/.scripts/keyboard.sh &
sudo /home/$USER/.scripts/hdmi-thinkpad.sh &
