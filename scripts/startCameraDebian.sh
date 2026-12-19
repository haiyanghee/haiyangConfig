#!/bin/sh

#with the help of these forums, this is the only way to make firefox recognize the camera (which is by manually starting it lol)
#https://bbs.archlinux.org/viewtopic.php?pid=2282711#p2282711
#https://neilzone.co.uk/2021/08/working-front-and-rear-cameras-on-debian-11-on-a-surface-pro-6-surfacebook-2-and-surface-go/
#https://neilzone.co.uk/2022/09/fixing-error-could-not-insert-v4l2loopback-key-was-rejected-by-service-when-using-linux-surface-on-debian-11/
gst-launch-1.0 libcamerasrc name="hi556" ! queue ! videoconvert ! video/x-raw,format=YUY2 ! v4l2sink name=v4l2sink-hi556 device=/dev/video60
