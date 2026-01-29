#!/bin/bash

cat > script.sh << EOF
#!/usr/bin/env bash

test -e function.sh || exit 1
source ./function.sh

read -r name
cat > "\$name"
file_check "\$name" < /dev/null
rm "\$name"

EOF
chmod 755 script.sh

SYNCHRO_ASSIGNMENT_DIR="/opt/se2001/$(basename "$(pwd)")"

TOTAL_PUBLIC_TESTCASES=$(find "$SYNCHRO_ASSIGNMENT_DIR/public" -type d -name "test_case*" | wc -l)
passed_public_testcases=0

evaluate() {
  test_case_dir=$1
  if diff <( ./script.sh < "$test_case_dir/input.txt" | col ) <( col < "$test_case_dir/output.txt" ); then
	  ((passed_public_testcases++))
	  echo PASSED
  else
	  echo FAILED
  fi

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

