#!/bin/bash

set -e

source modlist.sh

MODS="-mod=\
mods/$CF;\
mods/$VPPADMINTOOLS;\
"

echo $MODS

# $MODDIR/$SFRAMEWORK;\
# $MODDIR/$SGUNPLAY;\
# $MODDIR/$REALISTIC_WEAPONS;\
# $MODDIR/$REALISTIC_SUPPRESSORS;\
# $MODDIR/$REAL_WORLD_BALLISTICS\

IP=10.242.9.205

cd server

./DayZServer \
    -config=serverDZ.cfg \
    -ip=$IP \
    -port=2304 \
    $MODS \
    -BEPath=battleye \
    -profiles=profiles \
    -dologs \
    -adminlog \
    -netlog \
    -freezecheck

#-servermod=
