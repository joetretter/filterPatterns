#!/bin/env bash

[[ $DEBUG -ge 2 ]] && set -x

while getopts "i:" o; do
  case "$o" in
    i)
      ignoreFile="${OPTARG}"
      if [[ ! -f "$ignoreFile" ]]; then
        echo "Error: the ignoreFile _${ignoreFile}_ can't be found."
        exit 2
      fi
      ;;
    *) 
      echo "Usage: $0 [-i <ignoreFile> ]" 1>&2
      exit 2
      ;;
  esac
done

if [[ -z "$ignoreFile" ]]; then
  echo "Error: option -i <ignoreFile> is mandatory"
  exit 3
fi

mapfile -t allIgnPaterns < "$ignoreFile"

while read singleLine; do
  toOutput=true
  for theIgnorePattern in "${allIgnPaterns[@]}"
  do
    [[ $DEBUG -ge 1 ]] && echo "CHECK: _${singleLine}_ against _${theIgnorePattern}_"
    if [[ $singleLine =~ $theIgnorePattern ]]; then
      toOutput=false
      [[ $DEBUG -ge 1 ]] && echo MATCH
      break
    fi
  done
  if ( "$toOutput" ); then
    echo "$singleLine"
  fi
done 
