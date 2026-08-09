#!/bin/bash

fun_pause() {
  STATE=$(playerctl status 2>/dev/null)

  if [ "$STATE" == "Playing" ]; then
    echo ""
  elif [ "$STATE" == "Paused" ]; then
    echo ""
  fi
  return
}

if [ "$1" == "state" ]; then
  fun_pause
fi
