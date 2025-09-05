#!/usr/bin/env bash

PILOT_ID="38945"   # change to your pilot id
OUTPUT="flights.csv"
#COOKIE="YOUR_COOKIE_STRING_HERE"   # <-- paste your cookie string here

# CSV header
echo "year,dsId,flightId,date,points,airplane,airfield,distance_km,speed_kmh" > "$OUTPUT"

for YEAR in $(seq 2007 2025); do
    echo "Fetching $YEAR..."

    URL="https://www.onlinecontest.org/olc-3.0/gliding/flightbook.html?rt=olc&st=olcp&pi=${PILOT_ID}&sp=${YEAR}"
    BODY='{"q":"ds","st":"olc-league","offset":0}'

    RESPONSE=$(mktemp)
    STATUS=$(curl -s -w "%{http_code}" -X POST -o "$RESPONSE" \
        "$URL" \
        -H "Cookie: $COOKIE" \
        -H "Content-Type: application/json" \
        -H "Accept: application/json" \
        --data "$BODY")
    echo '$STATUS rep: $RESPONSE'
    if [ "$STATUS" -eq 404 ]; then
        echo "  -> No data for $YEAR (404)"
        rm "$RESPONSE"
        continue
    fi

    if [ "$STATUS" -ne 200 ]; then
        echo "  -> Error $STATUS for $YEAR"
        rm "$RESPONSE"
        continue
    fi

    # Loop over flights and enrich with flightId
    jq -c '.result[]' "$RESPONSE" | while read -r FLIGHT; do
        DSID=$(echo "$FLIGHT" | jq -r '.id')
        DATE=$(echo "$FLIGHT" | jq -r '(.dateOfFlight/1000 | strftime("%Y-%m-%d"))')
        POINTS=$(echo "$FLIGHT" | jq -r '.points')
        AIRPLANE=$(echo "$FLIGHT" | jq -r '.airplane')
        AIRFIELD=$(echo "$FLIGHT" | jq -r '.takeoff.name')
        DIST=$(echo "$FLIGHT" | jq -r '.distanceInKm')
        SPEED=$(echo "$FLIGHT" | jq -r '.speedInKmH')

        # fetch flightinfo page to extract the igc flightId
        INFO_URL="https://www.onlinecontest.org/olc-3.0/gliding/flightinfo.html?dsId=${DSID}"
        FLIGHT_ID=$(curl -s "$INFO_URL" -H "Cookie: $COOKIE" \
	    | grep -o 'flightId=-\?[0-9]\+' \
            | head -n 1 \
            | sed 's/flightId=//')

        echo "$YEAR,$DSID,$FLIGHT_ID,$DATE,$POINTS,\"$AIRPLANE\",\"$AIRFIELD\",$DIST,$SPEED" >> "$OUTPUT"
        echo "  -> $YEAR dsId=$DSID flightId=$FLIGHT_ID"
    done

    rm "$RESPONSE"
done

echo "Saved results to $OUTPUT"

