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

function printFileOperationsMenu() {
    cat <<'FILEOPERATIONSMENU'
---------------------------------------------------------------------
| 0 Back | 1 Delete | 2 Rename | 3 Make writable | 4 Make read-only |
---------------------------------------------------------------------
FILEOPERATIONSMENU
}

function operateOnFile() {
    while read -r input; do
        case $input in
          0)
            return
            ;;
          1)
            rm "$1"
            echo "$1 has been deleted."
            break
            ;;
          2)
            echo "Enter the new file name:"
            read -r newname
            mv "$1" "$newname"
            echo "$1 has been renamed as $newname"
            break
            ;;
          3)
            chmod 666 "$1"
            echo "Permissions have been updated."
            ls -l "$1"
            break
            ;;
          4)
            chmod 664 "$1"
            echo "Permissions have been updated."
            ls -l "$1"
            break
            ;;
          *)
              printFileOperationsMenu
        esac
    done
}

function findExecutable() {
    echo "Enter an executable name:"
    read -r executable
    foundExecutable=$(which "$executable")
    if [ ! -e "$foundExecutable" ]; then
        echo "The executable with that name does not exist!"
    else
        echo "Located in: $foundExecutable"
        echo "Enter arguments:"
        read -r -a args
        $foundExecutable "${args[@]}"
    fi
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
      if [ -d "$input" ]; then
        cd "$input" || return
      elif [ -f "$input" ]; then
        printFileOperationsMenu
        operateOnFile "$input"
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
      findExecutable
      ;;
    *)
      echo "Invalid option!"
      ;;
  esac
  printMenu
done