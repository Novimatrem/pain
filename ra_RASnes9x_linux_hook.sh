#!/bin/bash
cd "$(dirname "$0")"
sudo apt install -y winetricks
winetricks list-all | grep mono
winetricks forcemono
winetricks --force dotnet48 
WINEDLLOVERRIDES="RA_Integration=n,b" wine RASnes9x.exe
