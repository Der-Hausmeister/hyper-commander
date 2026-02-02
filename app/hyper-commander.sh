#!/usr/bin/env bash

printMenu() {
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
      echo "Not implemented!"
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
