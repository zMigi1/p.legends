#!/bin/bash

if [ "$#" -gt 0 ]
then
    if [ "$#" -ne 1 ]
    then
        echo "Error: Exactly one argument is required."
        exit 1
    fi

    case "$1" in
        1|2|3|4)
            bash "feature$1.sh"
            exit $?
            ;;
        *)
            echo "Error: Invalid argument."
            echo "Usage: bash main.sh [1-4]"
            exit 1
            ;;
    esac
fi

while true
do
    echo "================================================"
    echo "     BUSINESS TASK AND SALES TRACKING SYSTEM"
    echo "                Programming Legends"
    echo "================================================"
    echo "1. Task completion dashboard"
    echo "2. Interactive task manager"
    echo "3. Product and business tracker"
    echo "4. Sales tracker"
    echo "5. Exit"
    echo "================================================"
    echo "Enter your choice:"
    read choice

    case "$choice" in
        1)
            bash feature1.sh
            ;;
        2)
            bash feature2.sh
            ;;
        3)
            bash feature3.sh
            ;;
        4)
            bash feature4.sh
            ;;
        5)
            echo "Thank you for using our program."
            break
            ;;
        *)
            echo "Invalid choice. Please try again."
            ;;
    esac

    echo
done
