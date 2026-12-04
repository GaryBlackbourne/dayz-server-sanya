#!/bin/bash

source modlist.sh

MODS="-mod=CF;VppAdminTools"

IP=192.168.1.199

cd server

./DayZServer -config=serverDZ.cfg -ip=$IP -port=2304 $MODS -BEPath=battleye -profiles=profiles -dologs -adminlog -netlog -freezecheck


