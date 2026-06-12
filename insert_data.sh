#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
# should add each unique team to the teams table. 
# There should be 24 rows
TRUNCATE=$($PSQL "TRUNCATE TABLE games, teams");
tail -n +2 games.csv | while IFS=',' read -r col1 col2 col3 col4 col5 col6
do
  # check if team already exists
  WINNER=$($PSQL "SELECT team_id FROM teams WHERE name = '$col3'");
  if [[ -z $WINNER ]]
  then
    NEW_WINNER=$($PSQL "INSERT INTO teams(name) VALUES('$col3')");
    WINNER=$($PSQL "SELECT team_id FROM teams WHERE name = '$col3'");
  fi

  OPPONENT=$($PSQL "SELECT team_id FROM teams WHERE name = '$col4'");
  if [[ -z $OPPONENT ]]
  then
    NEW_OPPONENT=$($PSQL "INSERT INTO teams(name) VALUES('$col4')");
    OPPONENT=$($PSQL "SELECT team_id FROM teams WHERE name = '$col4'");
  fi

  GAMES=$($PSQL "INSERT INTO 
    games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) 
    VALUES('$col1','$col2','$WINNER','$OPPONENT','$col5','$col6')");
    
done
#TEAMS=$($PSQL "");