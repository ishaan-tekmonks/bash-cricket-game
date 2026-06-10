#!/bin/bash

toss() {

    echo
    echo "========== TOSS =========="
    echo "1. Heads"
    echo "2. Tails"

    while true
    do
        read -p "Choose (1=Heads, 2=Tails): " choice

        if [[ "$choice" =~ ^[12]$ ]]; then
            break
        fi

        echo "Invalid choice. Please enter 1 or 2."
    done

    toss_result=$((RANDOM % 2 + 1))

    if [ "$toss_result" -eq 1 ]; then
        echo "Result: Heads"
    else
        echo "Result: Tails"
    fi

    if [ "$choice" -eq "$toss_result" ]; then

        echo "You won the toss!"

        echo "1. Bat"
        echo "2. Bowl"

        while true
        do
            read -p "Choose (1=Bat, 2=Bowl): " decision

            if [[ "$decision" =~ ^[12]$ ]]; then
                break
            fi

            echo "Invalid choice. Please enter 1 or 2."
        done

        if (( decision == 1 )); then
            PLAYER_FIRST="bat"
        else
            PLAYER_FIRST="bowl"
        fi

    else

        echo "Computer won the toss."

        if [ $((RANDOM % 2)) -eq 0 ]; then
            PLAYER_FIRST="bat"
            echo "Computer chooses to bowl."
        else
            PLAYER_FIRST="bowl"
            echo "Computer chooses to bat."
        fi
    fi
}