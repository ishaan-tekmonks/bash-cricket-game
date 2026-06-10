# Bash Cricket Game

A terminal-based Hand Cricket game built using Bash Shell Scripting.

---

## Features

* Toss system (Heads/Tails)
* Choose to Bat or Bowl
* Two innings gameplay
* Target chasing
* Multiple wickets per innings
* Scoreboard tracking
* High score persistence using files
* Input validation
* Modular project structure
* Interactive terminal gameplay

---

## Project Structure

```text
bash-cricket-game/
│
├── cricket.sh
│
├── src/
│   ├── batting.sh
│   ├── bowling.sh
│   ├── toss.sh
│   ├── scoreboard.sh
│   └── storage.sh
│
├── config/
│   └── config.sh
│
├── data/
│   └── highscores.txt
│
├── logs/
│
├── screenshots/
│
├── README.md

```

---

## Concepts Practiced

### Bash Fundamentals

* Variables
* Arrays
* Functions
* Loops
* Conditional statements
* User input handling
* Arithmetic operations

### Intermediate Concepts

* Modular scripting
* File handling
* Reading and writing data
* Score persistence
* Input validation
* Random number generation
* Project structure organization

### Development Tools

* Git
* GitHub
* Linux Command Line

---

## How to Run

Clone the repository:

```bash
git clone <repository-url>
cd bash-cricket-game
```

Give execution permissions:

```bash
chmod +x cricket.sh
```

Run the game:

```bash
./cricket.sh
```

---

## Gameplay

1. Enter player details.
2. Select number of overs.
3. Play the toss.
4. Choose batting or bowling (if toss is won).
5. Complete both innings.
6. Chase the target or defend your score.
7. View match result and high score.

Example:

```text
========== TOSS ==========
1. Heads
2. Tails

Choose: 1

Result: Heads

You won the toss!

1. Bat
2. Bowl
```

---

## High Scores

The game stores player scores in:

```text
data/highscores.txt
```

Highest scores can be viewed after each match.

---

## Future Enhancements

* Tournament mode
* Difficulty levels
* Match statistics
* Player profiles
* Match logs
* Top 10 leaderboard
* Colored terminal output
* Commentary system
* Super Over support


