#!/bin/bash

for ((i=1; i<=10; i++))
do
  echo "Check element with atomic number: $i"
  output=$(./element.sh "$i")
  if printf '%s\n' "$output" | grep -q "The element with atomic number $i"
  then
    echo PASS
  else
    echo FAIL
  fi
done

echo "Check element with a non-existent atomic number: 11"
output=$(./element.sh 11)
if [[ "$output" == "I could not find that element in the database." ]]
then
  echo PASS
else
  echo FAIL
fi