#!/usr/bin/env bash

err() {
  echo "Error: $*"
  exit 1
}

req=("diff" "basename" "find")
executable="script.awk"   # student's AWK solution filename

for i in "${req[@]}"; do
  command -v "$i" >/dev/null 2>&1 || err "$i is not installed"
done

lab=$(basename "$PWD")
lab_path="/opt/se2001/$lab"

[[ -d "$lab_path" ]] || err "lab not found at $lab_path"

test_type="$1"
test_type=${test_type:-"public"}
test_type=${test_type%/}

if [[ $test_type == "private" ]]; then
  redir="/dev/null"
else
  redir="/dev/stdout"
fi

echo "${test_type^} Test Cases:"
if [[ ! -d "$lab_path/$test_type" ]]; then
  err "No $test_type test cases found"
fi

tc=0
passed=0
IFS=$'\n'
echo "< Actual Output | Expected Output >"

# --- Loop through test cases ---
for test_path in $(find "$lab_path/$test_type" -type d -name "test_case_*" | sort); do
  ((tc++))
  echo -n "Test Case $tc: "

  old_path="$test_path/old.csv"
  new_path="$test_path/new.csv"
  output_path="$test_path/output.txt"

  if [[ ! -f "$old_path" || ! -f "$new_path" ]]; then
    echo "Missing old.csv or new.csv in $test_path"
    continue
  fi
  if [[ ! -f "$output_path" ]]; then
    echo "Output file not found at $output_path"
    continue
  fi

  # Run student's AWK script on both input files
  if diff --color=always <(gawk -f "$executable" "$old_path" "$new_path") <(cat "$output_path") &>$redir; then
    echo "Passed!"
    ((passed++))
  else
    echo "Failed :("
  fi
done

if [[ $tc -eq 0 ]]; then
  err "No $test_type test cases found"
fi

if [[ $passed -eq $tc ]]; then
  echo "All $test_type test cases passed!"
else
  echo "$passed/$tc $test_type test cases passed"
  exit 1
fi
