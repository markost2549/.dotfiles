mkcd() {
    mkdir -p "$1" && cd "$1"
}

set-title() {
  print -Pn "\e]0;$1\a"
}

copy-to-clipboard() {
    local data
    # Read stdin, encode to base64, and strip all line breaks
    data=$(base64 | tr -d '\n')
    # Print the raw ANSI escape sequence directly to the terminal
    printf "\033]52;c;%s\a" "$data"
}

format-duration() {
    local seconds=$1

    local days=$((seconds / 86400))
    local hours=$((seconds % 86400 / 3600))
    local minutes=$((seconds % 3600 / 60))
    local remaining_seconds=$((seconds % 60))

    local result=""

    (( days > 0 )) && result+="${days}d "
    (( hours > 0 )) && result+="${hours}h "
    (( minutes > 0 )) && result+="${minutes}m "
    (( remaining_seconds > 0 )) && result+="${remaining_seconds}s"

    printf '%s\n' "${result:-0s}"
}