#!/bin/bash
set -e

sudo apt-get update -y

sudo apt-get install -y curl 

curl -fsSL https://deb.nodesource.com/setup_20.x | sudo bash -

sudo apt-get install -y nodejs

echo "NodeJS Installed Successfully"
echo "+++++++++++++++++++++++++++++++++++++"
echo "Node : $(node --version)"
echo "NPM  : $(npm --version)"
echo "+++++++++++++++++++++++++++++++++++++"

