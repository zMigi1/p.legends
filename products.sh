#!/bin/bash
while true
do

echo "===================================="
echo "    PRODUCT AND BUSINESS TRACKER"
echo "===================================="

echo "1. Add a product and business"
echo "2. View all records"
echo "3. Search for a product"
echo "4. Delete a record"
echo "5. Exit"

echo "Enter your choice:"
read choice
if [ "$choice" = "1" ]
then
    echo "Enter product name:"
    read product

    echo "Enter business name:"
    read business

    echo "$product - $business" >> products.txt

    echo "Record added successfully!"
elif [ "$choice" = "2" ]
then
    echo "Product and Business Records:"
    cat products.txt
elif [ "$choice" = "3" ]
then
    echo "Enter product name to search:"
    read search

    grep -iF -- "$search" products.txt
elif [ "$choice" = "4" ]
then
    echo "Enter product name:"
    read product

    echo "Enter business name:"
    read business

    grep -Fxv -- "$product - $business" products.txt > temp.txt
    mv temp.txt products.txt

    echo "Deletion process completed."

elif [ "$choice" = "5" ]
then
    echo "Thank you for using the tracker."
    break
else
    echo "Invalid choice. Please try again."
fi

done
