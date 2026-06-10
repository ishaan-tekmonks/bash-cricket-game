#!/bin/bash

save_score() {

    echo "$PLAYER_NAME,$PLAYER_SCORE" >> "$HIGHSCORE_FILE"
}

show_highscore() {

    [ ! -f "$HIGHSCORE_FILE" ] && return

    highest=$(sort -t',' -k2 -nr "$HIGHSCORE_FILE" | head -1)

    echo
    echo "===== HIGHEST SCORE ====="
    echo "$highest"
}
