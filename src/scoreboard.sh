#!/bin/bash

show_scoreboard() {

    local score=$1
    local wickets=$2
    local ball=$3

    echo
    echo "--------------------------"
    echo "Score : $score/$wickets"
    echo "Ball  : $ball/$TOTAL_BALLS"
    echo "--------------------------"
}