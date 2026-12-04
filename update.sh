#!/bin/bash

source modlist.sh

SERVER_APP_ID=223350 
DAYZ_APP_ID=221100

LOGIN=zattila97

cd steamcmd

./steamcmd.sh +force_install_dir ../server/ \
            +login ${LOGIN} \
            +app_update $SERVER_APP_ID \
            +workshop_download_item $DAYZ_APP_ID $CF \
            +workshop_download_item $DAYZ_APP_ID $VPPADMINTOOLS \
            +quit

