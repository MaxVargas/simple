#!/bin/bash
SAVEDIR=/home/max/rowena_separated #Code/simple/organized
FILES=/home/max/rowena #Code/simple/data
LIMIT=100

# FILES structure:
# |- 1.NEF
# |- 1.JPG
# |- 2.NEF
# |- 2.JPG
# ...

# SAVEDIR structure (init empty):
# |-- NEF
# | |-- 1/
# | |-- 2/
# | |-- ...
# | |-- N/
# |
# |-- JPG
# | |-- 1/
# | |-- 2/
# | |-- ...
# | |-- N/
# 
# Each subdirectory has COUNT markdown or text files

CURNT=1
COUNT=0

if [ ! -d "$SAVEDIR" ]; then
  mkdir $SAVEDIR
fi
if [ ! -d "$SAVEDIR/JPG" ]; then
  mkdir $SAVEDIR/JPG
fi
if [ ! -d "$SAVEDIR/NEF" ]; then
  mkdir $SAVEDIR/NEF
fi

create_curnt_dir () {
  if [ ! -d "$SAVEDIR/JPG/$CURNT" ]; then
    mkdir $SAVEDIR/JPG/$CURNT
  fi
  if [ ! -d "$SAVEDIR/NEF/$CURNT" ]; then
    mkdir $SAVEDIR/NEF/$CURNT
  fi
}
create_curnt_dir

ls $FILES | sort > tmp.txt

while IFS="" read -r f || [ -n "$p" ]
do
  if ((COUNT >= LIMIT)); then
    COUNT=0
    ((CURNT=CURNT+1))
    create_curnt_dir
  fi
  if [[ $f == *".JPG" ]]; then
    mv $FILES/$f $SAVEDIR/JPG/$CURNT/$f
    ((COUNT=COUNT+1))
  elif [[ $f == *".NEF" ]]; then
    mv $FILES/$f $SAVEDIR/NEF/$CURNT/$f
  else
    mv $FILES/$f $SAVEDIR/$f
  fi
done < tmp.txt

# cleanup
rm tmp.txt
