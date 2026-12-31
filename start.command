#!/bin/sh
# Double-click to build and start the site. Press Ctrl+C in this window to stop it.
cd "$(dirname "$0")" || exit 1
URL=http://localhost:8080/RestaurantTableReservationPlatform/home
(
  for _ in $(seq 1 120); do
    sleep 1
    curl -sf -o /dev/null "$URL" && { open "$URL"; exit; }
  done
) &
exec ./mvnw package cargo:run
