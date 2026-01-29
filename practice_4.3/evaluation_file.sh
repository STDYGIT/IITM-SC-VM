#!/bin/bash

bash "/opt/se2001/$(basename $PWD)/init.sh"

n=$(bash script.sh)

if [ "$n" != "2" ]; then
	exit 1
fi
