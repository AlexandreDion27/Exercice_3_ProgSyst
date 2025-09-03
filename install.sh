#!/bin/bash
CHEMIN=$(pwd)
mkdir -p ~/bin
mkdir -p ~/cegep
mkdir -p ~/projets
sudo pacman -Syu --noconfirm
sudo pacman -S --noconfirm git vim base-devel gdb python python-pip
cp "$CHEMIN/.bashrc" ~/
mkdir -p ~/.config
cp "$CHEMIN/.gitconfig" ~/.config/
