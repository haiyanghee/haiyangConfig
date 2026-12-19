#!/bin/sh

configDir=.config
curDir=$(pwd)
echo "current directory is: $curDir"
mkdir -p ~/.config

#symlink configs
for entry in "$configDir"/*
do
  echo "ln -s "$curDir/$entry" "$HOME/.config""
  ln -s "$curDir/$entry" "$HOME/.config" 
done

#link scripts
ln -s "$curDir/scripts" "$HOME/.scripts" 

cp "$curDir/.bashrc" "$HOME/.bashrc" 
cp "$curDir/.bash_profile" "$HOME/.bash_profile" 
cp "$curDir/.xinitrc" "$HOME/.xinitrc" 
cp "$curDir/.Xmodmap" "$HOME/.Xmodmap" 
cp "$curDir/.Xresources" "$HOME/.Xresources" 
cp "$curDir/.vimrc.minimal" "$HOME/.vimrc" 
