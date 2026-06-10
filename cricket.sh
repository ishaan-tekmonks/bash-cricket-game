#!/bin/bash

source config/config.sh

source src/toss.sh
source src/batting.sh
source src/bowling.sh
source src/scoreboard.sh
source src/storage.sh

PLAYER_SCORE=0
COMPUTER_SCORE=0

welcome_screen() {

    clear

    echo "=================================="
    echo "      BASH CRICKET GAME"
    echo "=================================="
}

get_player_details() {

    while true
    do
        read -p "Player Name: " PLAYER_NAME

        PLAYER_NAME=$(echo "$PLAYER_NAME" | xargs)

        if [[ -n "$PLAYER_NAME" ]]; then
            break
        fi

        echo "Player name cannot be empty."
    done

    while true
    do
        read -p "Overs (1-5): " OVERS

        if [[ "$OVERS" =~ ^[1-5]$ ]]; then
            break
        fi

        echo "Please enter a number between 1 and 5."
    done

    TOTAL_BALLS=$((OVERS * 6))
}

show_result() {

    echo
    echo "========== RESULT =========="

    echo "$PLAYER_NAME : $PLAYER_SCORE"
    echo "Computer      : $COMPUTER_SCORE"

    if [ "$PLAYER_SCORE" -gt "$COMPUTER_SCORE" ]; then
        echo "You Won!"
    elif [ "$PLAYER_SCORE" -lt "$COMPUTER_SCORE" ]; then
        echo "Computer Won!"
    else
        echo "Match Tied!"
    fi
}

play_match() {

    toss

    if [ "$PLAYER_FIRST" = "bat" ]; then

        player_batting

        TARGET=$((PLAYER_SCORE + 1))

        computer_batting

    else

        computer_batting

        TARGET=$((COMPUTER_SCORE + 1))

        player_batting
    fi

    show_result

    save_score

    show_highscore
}

main() {

    welcome_screen

    get_player_details

    play_match
}

main