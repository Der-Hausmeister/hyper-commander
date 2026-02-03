#!/usr/bin/env bash

function printMenu() {
  cat <<'MENU'
------------------------------
| Hyper Commander            |
| 0: Exit                    |
| 1: OS info                 |
| 2: User info               |
| 3: File and Dir operations |
| 4: Find Executables        |
------------------------------
MENU
}

function printFileMenu() {
  echo ""
  echo "The list of files and directories:"
  ## One can also access all files and directories in the current folder with arr=(*) or directly with "*"
  while read -r file; do
    if [ -d "$file" ]; then
      echo "D $file"
    else
      echo "F $file"
    fi
  done < <(ls -1)

  cat <<'FILEMENU'
---------------------------------------------------
| 0 Main menu | 'up' To parent | 'name' To select |
---------------------------------------------------
FILEMENU
}

function manageFiles() {
  # prompt file operations for user
  printFileMenu
  while read -r input; do
    if [ "$input" = 0 ]; then
      break
    elif [ "$input" = "up" ]; then
      cd ..
    else
      selected=$(find . -maxdepth 1 -mindepth 1 -name "$input")
      if [ -d "$selected" ]; then
        cd "$selected" || return
      elif [ -f "$selected" ]; then
        echo "Not implemented!"
      else
        echo "Invalid input!"
      fi
    fi
    printFileMenu
  done
}

echo "Hello $USER!"
printMenu
while read -r option; do
  case $option in
    0)
      echo "Farewell!"
      break
      ;;
    1)
      uname -no
      ;;
    2)
      whoami
      ;;
    3)
      manageFiles
      ;;
    4)
      echo "Not implemented!"
      ;;
    *)
      echo "Invalid option!"
      ;;
  esac
  printMenu
done