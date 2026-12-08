#!/bin/bash

PUSHOVER_APP_TOKEN="{{ op://kubernetes/pushover-notifier/pushover_app_token }}"
PUSHOVER_USER_KEY="{{ op://kubernetes/pushover/pushover_user_key }}"

# Function to send a Pushover message
send_pushover_message() {
    local message="$1"
    local title="${2:-Notification}"
    local priority="${3:-0}"
    local device="${4:-}"

    # Send the message using curl
    curl -s \
        --form-string "token=${PUSHOVER_APP_TOKEN}" \
        --form-string "user=${PUSHOVER_USER_KEY}" \
        --form-string "message=${message}" \
        --form-string "title=${title}" \
        --form-string "priority=${priority}" \
        --form-string "device=${device}" \
        https://api.pushover.net/1/messages.json
}

# Example usage:
# send_pushover_message "Your message" "Optional title" "Optional priority" "Optional device"
