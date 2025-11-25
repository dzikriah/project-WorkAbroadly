#!/bin/bash

# WorkAbroadly Documentation Quick Access
# Make this file executable: chmod +x QUICK_ACCESS.sh

echo "=================================="
echo "  WorkAbroadly Documentation"
echo "=================================="
echo ""
echo "Choose what to open:"
echo ""
echo "1) Documentation Hub (index.html)"
echo "2) Architecture Overview"
echo "3) Build Guide"
echo "4) Exit"
echo ""
read -p "Enter your choice (1-4): " choice

case $choice in
    1)
        echo "Opening Documentation Hub..."
        open index.html
        ;;
    2)
        echo "Opening Architecture Overview..."
        open architecture-overview.html
        ;;
    3)
        echo "Opening Build Guide..."
        open build-guide.html
        ;;
    4)
        echo "Goodbye!"
        exit 0
        ;;
    *)
        echo "Invalid choice. Please run the script again."
        exit 1
        ;;
esac

echo ""
echo "Documentation opened in your default browser!"
echo "Press any key to exit..."
read -n 1
