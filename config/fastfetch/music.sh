#!/usr/bin/env bash

status="$(playerctl status 2>/dev/null | head -n1)"
artist="$(playerctl metadata artist 2>/dev/null | head -n1)"
title="$(playerctl metadata title 2>/dev/null | head -n1)"

if [[ -z "$status" ]] || [[ "$status" == "Stopped" ]]; then
  echo "Not playing"
else
  echo "${artist} - ${title}"
fi

