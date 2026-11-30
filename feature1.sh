#!/bin/bash

# Feature 1: Task completion dashboard by Brayan Escobar

if [ ! -f tasks.txt ]
then
    echo "Task file not found."
    exit 1
fi

total=0
completed=0
pending=0

while IFS='|' read -r task status || [ -n "$task" ]
do
    if [ "$status" = "completed" ]
    then
        completed=$((completed + 1))
        total=$((total + 1))

    elif [ "$status" = "pending" ]
    then
        pending=$((pending + 1))
        total=$((total + 1))
    fi
done < tasks.txt

if [ "$total" -gt 0 ]
then
    percentage=$((completed * 100 / total))
else
    percentage=0
fi

display_progress()
{
    filled=$((percentage / 5))
    bar=""
    i=0

    while [ "$i" -lt 20 ]
    do
        if [ "$i" -lt "$filled" ]
        then
            bar="${bar}#"
        else
            bar="${bar}-"
        fi

        i=$((i + 1))
    done

    echo "[$bar] $percentage%"
}

display_tasks()
{
    number=0

    while IFS='|' read -r task status || [ -n "$task" ]
    do
        if [ "$status" = "$1" ]
        then
            number=$((number + 1))
            echo "$number. $task"
        fi
    done < tasks.txt

    if [ "$number" -eq 0 ]
    then
        echo "No tasks."
    fi
}

echo "================================================"
echo "           TASK COMPLETION DASHBOARD"
echo "================================================"
echo
echo "Total tasks:     $total"
echo "Completed tasks: $completed"
echo "Pending tasks:   $pending"
echo
echo "OVERALL PROGRESS"
display_progress
echo
echo "------------------------------------------------"
echo "COMPLETED TASKS"
echo "------------------------------------------------"
display_tasks completed
echo
echo "------------------------------------------------"
echo "PENDING TASKS"
echo "------------------------------------------------"
display_tasks pending
echo
echo "================================================"

if [ "$total" -eq 0 ]
then
    echo "Your task list is empty."

elif [ "$percentage" -eq 100 ]
then
    echo "Congratulations! All tasks are completed."

elif [ "$percentage" -ge 75 ]
then
    echo "Almost finished! Keep going."

elif [ "$percentage" -ge 50 ]
then
    echo "You are halfway there or better."

elif [ "$percentage" -gt 0 ]
then
    echo "Good start! Keep making progress."

else
    echo "Time to get started!"
fi

echo "================================================"