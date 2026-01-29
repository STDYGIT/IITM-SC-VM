#!/usr/bin/env bash

SYNCHRO_ASSIGNMENT_DIR="/opt/se2001/$(basename "$(pwd)")"
STUDENT_WORK_DIR=~/se2001/BPT2_problem_2

total_public_testcases=0
passed_public_testcases=0

evaluate() {
  test_case_dir=$1

  # Change to the student's work directory and run the student's script
  pushd $STUDENT_WORK_DIR > /dev/null
  rm -rf local_config global_config default_config random &>/dev/null
  xargs mkdir -p < $test_case_dir/input.txt
  bash script.sh
  popd > /dev/null

  ((total_public_testcases++))

  if diff -u <( col < "${test_case_dir}/output.txt")  <(ls default_config 2>/dev/null | col) ; then
    echo "PASS: ${test_case_dir}"
    ((passed_public_testcases++))
  else
    echo "FAIL: ${test_case_dir}"
  fi

  rm -rf local_config global_config default_config random &>/dev/null

}

while read -r test_case; do
  echo "-> $test_case" >&2
  [ -z "$test_case" ] && continue
  evaluate "$test_case"
done < <(find "$SYNCHRO_ASSIGNMENT_DIR/public" -type d -name "test_case*" | sort)

echo "Public Testcases Passed: $passed_public_testcases/$total_public_testcases" >&2

if [ "$passed_public_testcases" -ne "$total_public_testcases" ]; then
        echo "Not all testcases pass"
        exit 1
fi
