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
  # build
  tmpdir=data
  while read -r path contents; do
	  mkdir -p "$tmpdir/$(dirname "$path")"
	  touch "$tmpdir/$path"
	  if [[ -n "$contents" ]]; then
		  echo "$contents" > "$tmpdir/$path"
	  fi
  done < $test_case_dir/input.txt

  # execute
  student_output="$(
  {
	  bash script.sh "$tmpdir" </dev/null 2>&1 | sort | col
	  echo "---"
	  ls -R1 data
  })"

  # compare
  if diff <( col < "$test_case_dir/output.txt" ) <( cat <<< "$student_output" ); then
	  ((passed_public_testcases++))
	  echo "PASS: $test_case_dir"
  else
	  echo "FAIL: $test_case_dir"
  fi

  # teardown
  rm -rf "$tmpdir"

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

