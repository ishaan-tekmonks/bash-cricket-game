#!/bin/bash

# Bash Cricket Game

SCORE=0

welcome_screen() {
    clear
    echo "===================================="
    echo "       BASH CRICKET GAME 🏏"
    echo "===================================="
    echo
}

get_player_details() {
    read -p "Enter Player Name: " PLAYER_NAME

    while true
    do
        read -p "Enter number of overs (1-5): " OVERS

        if [[ "$OVERS" =~ ^[1-5]$ ]]; then
            break
        else
            echo "Please enter a value between 1 and 5."
        fi
    done

    TOTAL_BALLS=$((OVERS * 6))
}

show_scoreboard() {
    local ball=$1

    completed_overs=$(((ball - 1) / 6))
    current_ball=$(((ball - 1) % 6 + 1))

    echo
    echo "------------------------------------"
    echo "Score : $SCORE"
    echo "Overs : ${completed_overs}.${current_ball}"
    echo "------------------------------------"
    echo
}

save_score() {
    echo "$PLAYER_NAME,$SCORE" >> highscores.txt
}

show_highscore() {

    if [ ! -f highscores.txt ]; then
        echo
        echo "No high scores available yet."
        return
    fi

    highest=$(sort -t',' -k2 -nr highscores.txt | head -1)

    high_name=$(echo "$highest" | cut -d',' -f1)
    high_score=$(echo "$highest" | cut -d',' -f2)

    echo
    echo "========== HIGHEST SCORE =========="
    echo "Player : $high_name"
    echo "Score  : $high_score"
    echo "==================================="
}

play_match() {

    echo
    echo "Match Started!"
    echo

    for ((ball=1; ball<=TOTAL_BALLS; ball++))
    do

        while true
        do
            read -p "Choose runs (1-6): " player_run

            if [[ "$player_run" =~ ^[1-6]$ ]]; then
                break
            else
                echo "Invalid input. Enter a number between 1 and 6."
            fi
        done

        computer_run=$((RANDOM % 6 + 1))

        echo "Computer chose: $computer_run"

        if [ "$player_run" -eq "$computer_run" ]; then
            echo
            echo "🏏 OUT!"
            break
        fi

        SCORE=$((SCORE + player_run))

        show_scoreboard "$ball"
    done

    echo
    echo "===================================="
    echo "Match Over!"
    echo "Player : $PLAYER_NAME"
    echo "Final Score : $SCORE"
    echo "===================================="

    save_score
    show_highscore
}

main() {
    welcome_screen
    get_player_details
    play_match
}

main
