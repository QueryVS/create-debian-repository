#!/bin/bash

. $(pwd)/config

# disable remove .deb file from archive folder
echo 'Binary::apt::APT::Keep-Downloaded-Packages "1";' | sudo tee /etc/apt/apt.conf.d/10apt-keep-deb-archive

apt update
apt upgrade

apt install apt-mirror apache2

echo "set base_path    /var/spool/apt-mirror" >>/etc/apt/mirror.list

mkdir -p $apache_path/$repo_path

systemctl enable --now apache2

. $(pwd)/after-run-install-upgrade.sh

echo """


#################################################################
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@

# add repository on this /etc/apt/sources.list

deb [trusted=yes] http://$server_ip/$repo_path ./

## and disable with \# other repository address


#################################################################

"""
