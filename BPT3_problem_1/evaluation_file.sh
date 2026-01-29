#!/bin/bash

SYNCHRO_ASSIGNMENT_DIR="/opt/se2001/$(basename "$(pwd)")"

TOTAL_PUBLIC_TESTCASES=$(find "$SYNCHRO_ASSIGNMENT_DIR/public" -type d -name "test_case*" | wc -l)
passed_public_testcases=0

if [[ ! -f script.sh || ! -x script.sh ]]; then 
	echo "script.sh is not present or not executable"
	exit 1
fi

evaluate() {
  test_case_dir=$1

  # Run the setup script to prepare the environment
  source ${test_case_dir}/setup.sh

  bash script.sh </dev/null &> actual_output.txt

  # Compare the actual output with the expected output
  if diff "${test_case_dir}/output.txt" actual_output.txt ; then
    echo "PASS: ${test_case_dir}"
    ((passed_public_testcases++))
  else
    echo "FAIL: ${test_case_dir}"
  fi

  # Clean up
  rm -f actual_output.txt student_data.csv
}

while read -r test_case; do
  echo "-> $test_case" >&2
  [ -z "$test_case" ] && continue
  evaluate "$test_case"
done < <(find "$SYNCHRO_ASSIGNMENT_DIR/public" -type d -name "test_case*" | sort)

echo "Public Testcases Passed: $passed_public_testcases/$TOTAL_PUBLIC_TESTCASES" >&2

if [ "$passed_public_testcases" -ne "$TOTAL_PUBLIC_TESTCASES" ]; then
    exit 1
fi

