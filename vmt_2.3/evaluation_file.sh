#!/usr/bin/env bash

[[ ! -f script.sh ]] && echo "script.sh not found" && exit 1

chmod u+x script.sh

lab=$(basename "$PWD")
lab_path="/opt/se2001/$lab"

test_type=$1
test_type=${test_type:-"public"}
test_type=${test_type%/}

echo "${test_type^} Test Cases:"

tc=0
passed=0
IFS=$'\n'

echo "< Actual Output | Expected Output >"
for test_path in $(find "$lab_path/$test_type" -type d -name "test_case_*" | sort ); do
  ((tc++))

  echo -n "Test Case $tc: "
  old_conf="$test_path/old.conf"
  new_conf="$test_path/new.conf"
  output_path="$test_path/output.txt"
  if [[ ! -f "$output_path" ]]; then
    echo "Output files not found in the path $output_path"
    continue
  fi
  if diff --color=always <( ./"script.sh" "$old_conf" "$new_conf") <( col < "$output_path" ); then
	echo "Passed!"
	((passed++))
  else
	echo "Failed"
  fi
done

if [[ $passed -eq $tc ]]; then
  echo "All $test_type test cases passed!"
else
  echo "$passed/$tc $test_type test cases passed"
  exit 1
fi
