#!/bin/bash

# Feature 2: Interactive task manager by Brayan Escobar

if [ ! -f tasks.txt ]
then
    echo "Task file not found."
    exit 1
fi

next_task()
{
    while IFS='|' read -r task status || [ -n "$task" ]
    do
        if [ "$status" = "pending" ]
        then
            echo "Next available task: $task"
            return
        fi
    done < tasks.txt

    echo "No pending tasks."
}

view_pending()
{
    number=0

    while IFS='|' read -r task status || [ -n "$task" ]
    do
        if [ "$status" = "pending" ]
        then
            number=$((number + 1))
            echo "$number. $task"
        fi
    done < tasks.txt

    if [ "$number" -eq 0 ]
    then
        echo "No pending tasks."
        return 1
    fi

    return 0
}

add_task()
{
    echo "Enter the new task:"
    read -r new_task

    case "$new_task" in
        "")
            echo "Task name cannot be empty."
            ;;
        *"|"*)
            echo "Task name cannot contain the | character."
            ;;
        *)
            echo "$new_task|pending" >> tasks.txt
            echo "Task added successfully!"
            ;;
    esac
}

complete_task()
{
    echo "Pending tasks:"

    if ! view_pending
    then
        return
    fi

    echo
    echo "Enter the number of the completed task:"
    read selection

    number=0
    found=0

    > temp_tasks.txt

    while IFS='|' read -r task status || [ -n "$task" ]
    do
        if [ "$status" = "pending" ]
        then
            number=$((number + 1))

            if [ "$number" = "$selection" ]
            then
                status="completed"
                found=1
                completed_task="$task"
            fi
        fi

        printf '%s|%s\n' "$task" "$status" >> temp_tasks.txt

    done < tasks.txt

    if [ "$found" -eq 1 ]
    then
        mv temp_tasks.txt tasks.txt
        echo "Task completed: $completed_task"
    else
        rm temp_tasks.txt
        echo "Invalid task number."
    fi
}

while true
do
    echo "================================================"
    echo "              INTERACTIVE TASK MANAGER"
    echo "================================================"
    echo "1. View next pending task"
    echo "2. View all pending tasks"
    echo "3. Add a new task"
    echo "4. Mark a task as completed"
    echo "5. Return to main menu"
    echo "Enter your choice:"
    read choice

    case "$choice" in
        1)
            next_task
            ;;
        2)
            view_pending
            ;;
        3)
            add_task
            ;;
        4)
            complete_task
            ;;
        5)
            break
            ;;
        *)
            echo "Invalid choice. Please try again."
            ;;
    esac

    echo
done