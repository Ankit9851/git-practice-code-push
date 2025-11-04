#!/bin/bash

while true
do
    echo "=============================="
    echo "     BASH CALCULATOR"
    echo "=============================="
    echo "1. Addition"
    echo "2. Subtraction"
    echo "3. Multiplication"
    echo "4. Division"
    echo "5. Scientific Expression (bc)"
    echo "6. Exit"
    echo "=============================="
    read -p "Choose option (1-6): " choice

    case $choice in
        1)
            read -p "Enter first number: " a
            read -p "Enter second number: " b
            result=$(echo "$a + $b" | bc -l)
            echo "Result: $result"
            ;;
        2)
            read -p "Enter first number: " a
            read -p "Enter second number: " b
            result=$(echo "$a - $b" | bc -l)
            echo "Result: $result"
            ;;
        3)
            read -p "Enter first number: " a
            read -p "Enter second number: " b
            result=$(echo "$a * $b" | bc -l)
            echo "Result: $result"
            ;;
        4)
            read -p "Enter first number: " a
            read -p "Enter second number: " b
            if [ "$b" == "0" ]; then
                echo "Error: Division by zero not allowed!"
            else
                result=$(echo "$a / $b" | bc -l)
                echo "Result: $result"
            fi
            ;;
        5)
            read -p "Enter scientific expression: " expr
            result=$(echo "$expr" | bc -l)
            echo "Result: $result"
            echo "Example functions: sin(), cos(), sqrt(), log(), exp()"
            ;;
        6)
            echo "Exiting calculator. Thank you!"
            exit 0
            ;;
        *)
            echo "Invalid choice. Enter 1-6 only."
            ;;
    esac

    echo ""
    read -p "Press Enter to continue..."
done

