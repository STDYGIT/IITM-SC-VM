#!/usr/bin/bash

# Base directory
BASE_DIR="$(pwd)"

# Initialize a counter for passed tests
passed_tests=0
total_tests=150  # 5 departments * 3 teams * 10 projects = 150 project files

# Function to check the existence of a file
check_file() {
    if [ -f "$1" ]; then
        echo "File $1 exists."
        passed_tests=$((passed_tests + 1))
    else
        echo "File $1 does not exist."
        exit 1
    fi
}

# Loop through departments
for dept in Dept{1..5}; do
  # Loop through teams
  for team in Team{A..C}; do
    # Directory for the team
    TEAM_DIR="$BASE_DIR/$dept/$team"

    # Check project files
    for project in {1..10}; do
      check_file "$TEAM_DIR/project$project"
    done
  done
done

# Summary of results
echo "Passed tests: $passed_tests/$total_tests"
if [ "$passed_tests" -ne "$total_tests" ]; then
    exit 1
else
    exit 0
fi
