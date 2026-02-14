#!/bin/bash

COURSE="Bash Scripting"

# Option Handling
while getopts "c:ih" opt; do
  case $opt in
    c)
      COURSE=$OPTARG
      ;;
    h)
      echo "Usage: $0 [-c course]"
      exit 0
      ;;
    *)
      echo "Invalid Option"
      exit 1
      ;;
  esac
done

echo "==== Student Registration System ===="

# Input
read -p "Enter Student Name: " NAME
read -p "Enter Email: " EMAIL
read -p "Enter Phone Number: " PHONE

# Validate Name
if [ -z "$NAME" ]; then
  echo "Error: Name cannot be empty"
  exit 1
fi

# Validate Email
if [[ "$EMAIL" != *"@"* ]]; then
  echo "Error: Invalid email. Must contain @"
  exit 1
fi

# Generate Student ID
STUDENT_ID="STU-$(date +%Y%m)-$RANDOM"

# Timestamp
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")

# Save to File
echo "$STUDENT_ID | $NAME | $EMAIL | $PHONE | $COURSE | $TIMESTAMP" >> students.txt

# Display Confirmation
echo ""
echo "===== Registration Successful ====="
echo "Student ID: $STUDENT_ID"
echo "Name: $NAME"
echo "Email: $EMAIL"
echo "Phone: $PHONE"
echo "Course: $COURSE"
echo "Registered at: $TIMESTAMP"
echo "Record saved to students.txt"

