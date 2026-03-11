#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

## Asking for username

echo -e "\nEnter your username:"
read USERNAME

if [[ ${#USERNAME} -gt 22 ]]
  then
  echo "Your username cannot exceed 22 characters."
else
  USER=$($PSQL "
  SELECT * 
  FROM users
  WHERE username = '$USERNAME'; 
  ")

  ## generate RANDOM NUMBER
  RANDOM_NUMBER=$((RANDOM % 1000 + 1))

  ## update guesses count
  NUMBER_OF_GUESSES=0

  ## function that checks every input
  INPUT_CHECKER(){
  read GUESS

  ## check if it is not a number. 
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
    then 
    echo "That is not an integer, guess again:"
    INPUT_CHECKER
  ## if it is higher than the number.  
  elif [[ $GUESS -gt $RANDOM_NUMBER ]]
    then
    echo "It's lower than that, guess again:"
    (( NUMBER_OF_GUESSES++ ))
    INPUT_CHECKER
  ## if it is lower than the number.  
  elif [[ $GUESS -lt $RANDOM_NUMBER ]]
    then
    echo "It's higher than that, guess again:"
    (( NUMBER_OF_GUESSES++ ))
    INPUT_CHECKER
  ## if it the user guessed the number.  
  else
    (( NUMBER_OF_GUESSES++ ))
    echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $RANDOM_NUMBER. Nice job!"
  fi

  }

  ## create an insert for a new game
  ADD_NEW_GAME(){
    USER_ID=$1
    $PSQL "INSERT INTO games(user_id)
          VALUES('$USER_ID')
          RETURNING game_id;
          "
  }

  ## if user doesnt exist we create a new one 
  if [[ -z $USER ]] 
  then

  INSERT_USER_ID=$($PSQL "
    INSERT INTO users(username)
    VALUES('$USERNAME')
    RETURNING user_id;
  ")

  GAME_ID=$(ADD_NEW_GAME $INSERT_USER_ID | head -n1 | xargs)

  echo "Welcome, $USERNAME! It looks like this is your first time here." 
  echo -e "\nGuess the secret number between 1 and 1000:"
  
  INPUT_CHECKER

  UPDATE_GUESSES=$($PSQL "
    UPDATE games
    SET guesses = $NUMBER_OF_GUESSES
    WHERE game_id = $GAME_ID;
  ")
 
  ## if the user already exists we print his name and let him guess at once.
  else
  # getting user_id
  IFS="|" read USER_ID USER_NAME <<< "$USER"

  PLAYER_INFO=$($PSQL "
    SELECT 
      COUNT(*) as total,
      MIN(guesses) as best_game  
    FROM games
    where user_id = '$USER_ID';
  ")

  IFS="|" read TOTAL_GAMES BEST_GAME <<< "$PLAYER_INFO"

  echo "Welcome back, $USERNAME! You have played $TOTAL_GAMES games, and your best game took $BEST_GAME guesses."
  GAME_ID=$(ADD_NEW_GAME $USER_ID | head -n1 | xargs)

  echo -e "\nGuess the secret number between 1 and 1000:"
  INPUT_CHECKER

  UPDATE_GUESSES=$($PSQL "
    UPDATE games
    SET guesses = $NUMBER_OF_GUESSES
    WHERE game_id = $GAME_ID;
  ")

  fi

fi

