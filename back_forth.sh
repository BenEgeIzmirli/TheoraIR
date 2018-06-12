#!/bin/bash

if [ "$#" -ne "1" ]
then
    echo "Need a file to convert to and fro"
    exit
fi

make
./ogg_to_oir $1
./oir_to_ogg /tmp/out.oir
make clean
