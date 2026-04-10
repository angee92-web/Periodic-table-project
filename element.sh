
#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
else

if [[ $1 =~ ^[0-9]+$ ]]
then
ELEMENT=$($PSQL "SELECT atomic_number,symbol,name FROM elements WHERE atomic_number=$1")
elif [[ ${#1} -le 2 ]]
then
ELEMENT=$($PSQL "SELECT atomic_number,symbol,name FROM elements WHERE symbol='$1'")
else
ELEMENT=$($PSQL "SELECT atomic_number,symbol,name FROM elements WHERE name='$1'")
fi

if [[ -z $ELEMENT ]]
then
echo "I could not find that element in the database."
else

echo $ELEMENT | while IFS="|" read ATOMIC SYMBOL NAME
do

DATA=$($PSQL "SELECT atomic_mass,melting_point_celsius,boiling_point_celsius,type FROM properties JOIN types USING(type_id) WHERE atomic_number=$ATOMIC")

echo $DATA | while IFS="|" read MASS MELT BOIL TYPE
do
echo "The element with atomic number $ATOMIC is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
done

done

fi
fi


# update
