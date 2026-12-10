#!/bin/bash

set -e

if [ -z ${LOGIN} ]; then
    echo "Steam LOGIN is empty. Set LOGN variable before running"
    exit 1
fi

# acquire modlist
source modlist.sh

SERVER_APP_ID=223350 
DAYZ_APP_ID=221100

DLDIR=$PWD/server/steamapps/workshop/content/$DAYZ_APP_ID

KEYSDIR=$PWD/server/keys

MODDIR=$PWD/server/mods
mkdir -p $MODDIR

STEAM_ARGS=""
for M in $MODLIST; do
    STEAM_ARGS+="+workshop_download_item ${DAYZ_APP_ID} $M validate "
done

# download server
steamcmd/steamcmd.sh +force_install_dir $PWD/server/ \
              +login ${LOGIN} \
              +app_update $SERVER_APP_ID validate \
              ${STEAM_ARGS} \
              +quit

# download and install mods to our mods directory and register their keys
for M in $MODLIST; do
    echo "installing ${M}"

    ln -sfn $DLDIR/$M $MODDIR/$M

    if find $DLDIR/$M -type f -name '*.bikey' | grep -q .; then
        find $DLDIR/$M/ -type f -name '*.bikey' -exec cp -f {} "$KEYSDIR/" \;
    else
        echo "No key found for ${M}"
    fi
done

echo "Finished!"
