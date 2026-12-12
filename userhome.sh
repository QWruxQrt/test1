#!/usr/bin/env bash

PASSWD="/etc/passwd"
USER_="$USER"
state="userset"
HELP=$'Usage: userhome {[-f file] [username]| --help | --usage}\n\tIf file is not set, defaults to /etc/passwd\n\tIf username not set, defaults to current user\n\tIf user not found, exits with 1; If file not found, exits with 2; --help and --usage shows this message; '

for arg in "$@"
do
    case $state in
        userset)
            case $arg in
                --usage) echo "$HELP" 1>&2 ; exit 0;;
                --help)  echo "$HELP" 1>&2 ; exit 0;;
                -f) state="-f";;
                --) state="--";;
                *) USER_="$arg";;
            esac;;
        -f) PASSWD="$arg"; state="userset";;
        --) USER_="$arg";;
    esac
done

if [[ $state != "userset" && $state != "--" ]]; then
    echo "$HELP" 1>&2; exit 3;
fi

if [[ ! -f "$PASSWD" ]]; then
    echo "file not found" 1>&2; exit 2;
fi
if  ln=;( cat "$PASSWD" | cut -d : -f 1,6 | grep "^$USER_:[^:]*" ); then
    echo "$ln" | cut -d : -f 2 ; exit 0;
else
echo "User not found" 1>&2; exit 1;
fi
