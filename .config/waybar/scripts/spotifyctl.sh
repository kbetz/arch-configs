#!/bin/bash

# Force exit in case of error
#set -Eeou pipefail
#trap 'error_handler' ERR

export SPCTL='playerctl -p spotify'

error_handler() {
  echo "I/O error, script terminated"
}

play_pause() {
  player_status=$($SPCTL status 2> /dev/null)
  $SPCTL play-pause 2> /dev/null
}

song_title() {
  artist=$($SPCTL metadata artist 2> /dev/null)
  title=$($SPCTL metadata title 2> /dev/null)
  echo "$artist - $title"
}

main() {
  old_text=''
  new_text=''
  while true
  do
    player_status=$($SPCTL status 2> /dev/null)
    data=$(song_title)

    if [ "$player_status" = "Playing" ]; then
      new_text="  $data"
    elif [ "$player_status" = "Paused" ]; then
      new_text="  $data"
    else
      new_text="󰝛"
      sleep 1
    fi

    if [ "$new_text" != "$old_text" ]; then
      old_text="$new_text"
      echo "$new_text"
    fi
    sleep .2
  done
}

if [ "$#" -ne 1 ]; then
  main
else
  if declare -f "$1" > /dev/null
  then
    # call arguments verbatim
    "$@"
  else
    # Show a helpful error
    echo "'$1' is not a known function name" >&2
    exit 1
  fi
fi


