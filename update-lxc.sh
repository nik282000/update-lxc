#!/bin/bash

sudo lxc-ls -f
echo -n 'LXC to upgrade: '
read container
sudo lxc-attach $container -- apt update
sudo lxc-attach $container -- apt list --upgradable
read -r -p "Continue? [y/n] " input
case $input in
      [yY][eE][sS]|[yY])
            echo "Upgrading"
            sudo lxc-attach $container -- apt upgrade
            ;;
      [nN][oO]|[nN])
            echo "Chanceled"
            exit 0
            ;;
      *)
            echo "Invalid input..."
            exit 1
            ;;
esac
read -r -p "Reboot Container [y/n] " input
case $input in
    [yY][eE][sS]|[yY])
        echo "Rebooting"
        sudo lxc-attach $container -- systemctl reboot
        ;;
    [nN][oO]|[nN])
        echo "No Reboot"
        exit 0
        ;;
      *)
        echo "Invalid input..."
        exit 1
        ;;
esac
