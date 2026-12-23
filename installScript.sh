#!/bin/sh

configDir=.config
curDir=$(pwd)
echo "current directory is: $curDir"
mkdir -p ~/.config

#symlink configs
for entry in "$configDir"/*
do
  if test -e "$HOME/$entry" ; then
      echo "$HOME/$entry exists, skipping..."
      continue
  fi
  echo "ln -s "$curDir/$entry" "$HOME/$entry""
  ln -s "$curDir/$entry" "$HOME/$entry" 
done

#link scripts
test -e "$HOME/.scripts"  || { echo "Linking .scripts" ; ln -s "$curDir/scripts" "$HOME/.scripts" ; }

#cp "$curDir/.bashrc" "$HOME/.bashrc" 
#cp "$curDir/.xinitrc" "$HOME/.xinitrc" 

cp "$curDir/.Xmodmap" "$HOME/.Xmodmap" 
cp "$curDir/.bash_profile" "$HOME/.bash_profile" 
cp "$curDir/.Xresources" "$HOME/.Xresources" 
cp "$curDir/.vimrc.minimal" "$HOME/.vimrc" 
