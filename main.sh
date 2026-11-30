#!/bin/bash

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