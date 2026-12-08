#!/bin/bash

set -e

if [ -z ${LOGIN} ]; then
    printf "Steam LOGIN is empty. Set LOGN variable before running"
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

cd steamcmd

# download the server and mods from steam
./steamcmd.sh +force_install_dir $PWD/../server/ \
            +login ${LOGIN} \
            +app_update $SERVER_APP_ID \
            +workshop_download_item $DAYZ_APP_ID $CF \
            +workshop_download_item $DAYZ_APP_ID $VPPADMINTOOLS \
            +workshop_download_item $DAYZ_APP_ID $SFRAMEWORK \
            +workshop_download_item $DAYZ_APP_ID $SGUNPLAY \
            +workshop_download_item $DAYZ_APP_ID $REALISTIC_WEAPONS \
            +workshop_download_item $DAYZ_APP_ID $REALISTIC_SUPPRESSORS \
            +workshop_download_item $DAYZ_APP_ID $REAL_WORLD_BALLISTICS \
            +quit

cd $MODDIR


# install downloaded mods to our mods directory and register their keys
for M in $MODLIST; do
    echo "installing ${M}"

    ln -sfn $DLDIR/$M $M

    if find $DLDIR/$M -type f -name '*.bikey' | grep -q .; then
        find $DLDIR/$M/ -type f -name '*.bikey' -exec cp -f {} "$KEYSDIR/" \;
    else
        echo "No key found for ${M}"
    fi
done

echo "Finished!"
