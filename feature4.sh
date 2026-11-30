#!/bin/bash

# Feature 4: Sales tracker by Louw

while true
do
    echo "===================================="
    echo "          SALES TRACKER"
    echo "===================================="
    echo "1. Record a sold product"
    echo "2. View all sold products"
    echo "3. Search for a sold product"
    echo "4. View total number of sales"
    echo "5. Return to main menu"
    echo "Enter your choice:"
    read choice

    if [ "$choice" = "1" ]
    then
        echo "Enter sold product name:"
        read product

        echo "Enter business name:"
        read business

        echo "$product - $business" >> sales.txt
        echo "Sale recorded successfully!"

    elif [ "$choice" = "2" ]
    then
        echo "Sold Product Records:"
        cat sales.txt

    elif [ "$choice" = "3" ]
    then
        echo "Enter sold product name to search:"
        read search

        if grep -iF -- "$search" sales.txt
        then
            echo "Sale found."
        else
            echo "No matching sale found."
        fi

    elif [ "$choice" = "4" ]
    then
        total=$(wc -l < sales.txt)
        echo "Total number of sales: $total"

    elif [ "$choice" = "5" ]
    then
        break

    else
        echo "Invalid choice. Please try again."
    fi

    echo
done