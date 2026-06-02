#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi


if [[ $1 =~ ^[0-9]+$ ]]
then
  ELEMENT_DATA=$($PSQL "SELECT atomic_number, name, symbol, types.type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id) WHERE atomic_number = $1;")
else
  
  ELEMENT_DATA=$($PSQL "SELECT atomic_number, name, symbol, types.type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id) WHERE symbol = '$1' OR name = '$1';")
fi


if [[ -z $ELEMENT_DATA ]]
then
  echo "I could not find that element in the database."
else
  
  echo "$ELEMENT_DATA" | while IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELTING BOILING
  do
    
    AN=$(echo $ATOMIC_NUMBER | xargs)
    N=$(echo $NAME | xargs)
    S=$(echo $SYMBOL | xargs)
    T=$(echo $TYPE | xargs)
    M=$(echo $MASS | xargs)
    MP=$(echo $MELTING | xargs)
    BP=$(echo $BOILING | xargs)

    echo "The element with atomic number $AN is $N ($S). It's a $T, with a mass of $M amu. $N has a melting point of $MP celsius and a boiling point of $BP celsius."
  done
fi
