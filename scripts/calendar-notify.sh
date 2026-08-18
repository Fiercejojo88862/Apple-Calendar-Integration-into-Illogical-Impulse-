#!/usr/bin/env bash

# Cache file to prevent duplicate alerts for the same event
CACHE_FILE="/tmp/khal_notified_events"
touch "$CACHE_FILE"

# Fetch events occurring in the next 15 minutes
# Format: "Event Title :: HH:MM-HH:MM"
khal list now 15m --format "{title}::{start-time}-{end-time}" 2>/dev/null | while IFS= read -r line; do
    [[ -z "$line" || "$line" =~ ^(Today|Tomorrow|[0-9]{4}-[0-9]{2}-[0-9]{2}) ]] && continue

    EVENT_TITLE=$(echo "$line" | awk -F'::' '{print $1}')
    EVENT_TIME=$(echo "$line" | awk -F'::' '{print $2}')
    EVENT_ID="${EVENT_TITLE}_${EVENT_TIME}"

    # Trigger notification if not already sent
    if ! grep -Fxq "$EVENT_ID" "$CACHE_FILE"; then
notify-send -u normal -a "Calendar" -i "x-office-calendar" -h boolean:sound-enabled:false -h int:suppress-sound:1 "$EVENT_TITLE" "$EVENT_TIME"
        echo "$EVENT_ID" >> "$CACHE_FILE"
    fi
done
