#!/bin/bash

# Script to run number guessing game

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# random number that the user needs to guess
ANSWER=$(( RANDOM % 1000 + 1))
# number of guesses the user has made so far
NUM_GUESSES=0

MAIN() {
  # ask user for their name
  echo "Enter your username:"
  read USERNAME
  # check if user is already in database
  FIND_USER_RESULT=$($PSQL "select username from userdata where username='$USERNAME'")
  # if not found
  if [[ -z $FIND_USER_RESULT ]]
  then
    # greet them
    echo "Welcome, $USERNAME! It looks like this is your first time here."
    # add them to the database. TO DO: move this to end after completion of game!
    INSERT_USER_RESULT=$($PSQL "insert into userdata(username) values('$USERNAME')")
  else
    # greet them
    echo "Welcome back, $USERNAME! You have played <games_played> games, and your best game took <best_game> guesses."
  fi
}

MAIN