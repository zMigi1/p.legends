#!/bin/bash

while true
do
    echo "===================================="
    echo "          SALES TRACKER"
    echo "===================================="

    echo "1. Record a sold product"
    echo "2. View all sold products"
    echo "3. Search for a sold product"
    echo "4. View total number of sales"
    echo "5. Exit"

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
        echo "Thank you for using the sales tracker."
        break
    fi
done