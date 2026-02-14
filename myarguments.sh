#!/bin/bash

echo "script name: $1"
echo "first argument: $2"
echo "second arguments: $@"
echo "total arguments: $#"

if [ $# -lt 2 ]; then
 	echo "Usage $0 <name> <age>"
	exit 1
fi
echo "Hello $1 You are $2 years old."
