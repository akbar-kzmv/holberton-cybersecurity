#!/bin/bash
mkdir -p "$1" && sudo chown :"$2" "$1" && sudo chmod 3770 "$1"

