#!/bin/bash
# Tells the players, saves the world and ends the server (about 15 seconds).
echo stop > "$(dirname "$(readlink -f "$0")")/stop.txt"
