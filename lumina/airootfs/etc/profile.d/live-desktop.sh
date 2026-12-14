#!/bin/bash
# Acceso directo al instalador solo en la sesión Live de luminauser
if [ "$USER" = "luminauser" ] && [ -f /usr/share/applications/instalar-lumina.desktop ]; then
    mkdir -p "$HOME/Desktop"
    if [ ! -f "$HOME/Desktop/instalar-lumina.desktop" ]; then
        cp /usr/share/applications/instalar-lumina.desktop "$HOME/Desktop/"
        chmod +x "$HOME/Desktop/instalar-lumina.desktop"
    fi
fi
