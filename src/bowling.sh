#!/bin/bash

computer_batting() {

    local score=0
    local wickets=0

    echo
    echo "========== COMPUTER INNINGS =========="

    for ((ball=1; ball<=TOTAL_BALLS; ball++))
    do

        while true
        do
            read -p "Choose bowl (1-6): " bowl

            if [[ "$bowl" =~ ^[1-6]$ ]]; then
                break
            fi

            echo "Invalid input. Please enter a number between 1 and 6."
        done

        computer_run=$((RANDOM % 6 + 1))

        echo "Computer played: $computer_run"

        if (( bowl == computer_run )); then

            wickets=$((wickets + 1))

            echo "🏏 Computer OUT!"
            echo "Wickets: $wickets/$MAX_WICKETS"

            if (( wickets == MAX_WICKETS )); then
                echo "Computer all out!"
                break
            fi

        else

            score=$((score + computer_run))
        fi
        
        show_scoreboard "$score" "$wickets" "$ball"

        if [ -n "$TARGET" ] && [ "$score" -ge "$TARGET" ]; then
            break
        fi
    done

    COMPUTER_SCORE=$score
}