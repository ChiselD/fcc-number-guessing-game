#!/bin/bash

# Script to run number guessing game

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# random number that the user needs to guess
ANSWER=$(( RANDOM % 1000 + 1))
# number of guesses the user has made so far
echo "The answer is $ANSWER"
NUM_GUESSES=0
GAMES_PLAYED=0
BEST_GAME=0

MAIN() {
  # ask user for their name
  echo "Enter your username:"
  read USERNAME
  # check if user is already in database
  FIND_USER_RESULT=$($PSQL "select username from userdata where username='$USERNAME';")
  # if not found
  if [[ -z $FIND_USER_RESULT ]]
  then
    # greet them
    echo "Welcome, $USERNAME! It looks like this is your first time here."
    # add them to the database
    INSERT_USER_RESULT=$($PSQL "insert into userdata(username) values('$USERNAME');")
  else
    # get data on their previous games played
    GAMES_PLAYED=$($PSQL "select games_played from userdata where username='$USERNAME';")
    BEST_GAME=$($PSQL "select best_game from userdata where username='$USERNAME';")
    # greet them
    echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
  fi
  # start guessing game
  echo "Guess the secret number between 1 and 1000:"
  read GUESS
  # while loop for as long as user hasn't guessed answer
  while [[ $GUESS != $ANSWER ]]
  do
  # increment var to track number of guesses
  ((NUM_GUESSES++))
  # if the guess was not an integer
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    read GUESS
  # if the user's guess was too high
  elif [[ $GUESS > $ANSWER ]]
  then
    echo "It's lower than that, guess again:"
    read GUESS
  # if the user's guess was too low
  elif [[ $GUESS < $ANSWER ]]
  then 
    echo "It's higher than that, guess again:"
    read GUESS
  else
    echo "An unidentified error occurred. Sorry :("
  fi
  done
  # increment var to track number of guesses one last time (to count the very first guess)
  ((NUM_GUESSES++))
  echo "You guessed it in $NUM_GUESSES tries. The secret number was $ANSWER. Nice job!"
  # update this user's number of games played
  ((GAMES_PLAYED++))
  GAMES_PLAYED_UPATE=$($PSQL "update userdata set games_played=$GAMES_PLAYED where username='$USERNAME';")
  # check if user set new personal record and update it if so
  if [[ $BEST_GAME == 0 || $NUM_GUESSES -le $BEST_GAME ]]
  then
    BEST_GAME_UPDATE=$($PSQL "update userdata set best_game=$NUM_GUESSES where username='$USERNAME';")
  fi
}

MAIN
