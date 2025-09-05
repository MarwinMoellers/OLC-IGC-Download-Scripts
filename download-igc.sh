#!/usr/bin/env bash
CSV_FILE="flights.csv"                     # input CSV
BASE_URL="https://www.onlinecontest.org/olc-3.0/gliding/download.html"

# Skip header, loop over CSV lines
tail -n +2 "$CSV_FILE" | while IFS=',' read -r YEAR DSID FLIGHT_ID DATE POINTS AIRPLANE AIRFIELD DIST SPEED; do
    # Remove quotes
    YEAR=$(echo "$YEAR" | tr -d '"')
    DSID=$(echo "$DSID" | tr -d '"')
    FLIGHT_ID=$(echo "$FLIGHT_ID" | tr -d '"')

    FILE="${DSID}.igc"
    URL="${BASE_URL}?flightId=${FLIGHT_ID}"

    echo "Downloading $FILE from $URL cookie $COOKIE"

    curl -Ls \
        -H "Cookie: $COOKIE" \
        $URL > $FILE

done

