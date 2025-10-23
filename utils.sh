# This file contains all of my exported util functions
# This file is loaded by .zshrc file

# Custom command-not-found handler: open non-binary files in $EDITOR
command_not_found_handler() {
  local file=$1
  # Only handle if single argument, and it's a regular file, not a directory
  if [[ $# -eq 1 && -f $file && ! -x $file ]]; then
    # Optionally, check if file is a text file
    if file "$file" | grep -qE 'text|ASCII|Unicode|script'; then
      "$EDITOR" "$file"
      return 0
    fi 
  fi
  # Fallback to default message if not a file
  print -u2 "zsh: command not found: $1"
  return 127
}
