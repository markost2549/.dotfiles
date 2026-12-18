mkcd() {
    mkdir -p "$1" && cd "$1"
}

set-title() {
  print -Pn "\e]0;$1\a"
}

osc52-copy() {
    local data
    # Read stdin, encode to base64, and strip all line breaks
    data=$(base64 | tr -d '\n')
    # Print the raw ANSI escape sequence directly to the terminal
    printf "\033]52;c;%s\a" "$data"
}