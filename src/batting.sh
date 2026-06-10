#!/bin/bash

player_batting() {

    local score=0
    local wickets=0

    echo
    echo "========== YOUR INNINGS =========="

    for ((ball=1; ball<=TOTAL_BALLS; ball++))
    do

        while true
        do
            read -p "Choose run (1-6): " run

            if [[ "$run" =~ ^[1-6]$ ]]; then
                break
            fi

            echo "Invalid input. Please enter a number between 1 and 6."
        done

        computer_run=$((RANDOM % 6 + 1))

        echo "Computer chose: $computer_run"

        if [ "$run" -eq "$computer_run" ]; then

            wickets=$((wickets + 1))

            echo "OUT!"

            if [ "$wickets" -eq "$MAX_WICKETS" ]; then
                break
            fi

        else

            score=$((score + run))
        fi

        show_scoreboard "$score" "$wickets" "$ball"

        if [ -n "$TARGET" ] && [ "$score" -ge "$TARGET" ]; then
            break
        fi
    done

    PLAYER_SCORE=$score
}