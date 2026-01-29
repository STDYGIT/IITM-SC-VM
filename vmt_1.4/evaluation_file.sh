#!/usr/bin/env bash

err(){
  echo "Error: $*"
  exit 1
}

req=( "diff" "basename" "col" "find" "pushd" "popd" )
executable="Makefile"
for i in "${req[@]}"; do
  command -v "$i" > /dev/null 2>&1 || err "$i is not installed"
done

cat << EOF > script.sh
#!/usr/bin/env bash

exe(){
  echo ">>> \$@"
  \$@
}

rand_dir=\$(mktemp -d XXXXXX)

pushd "\$rand_dir" > /dev/null || exit 1

exec="../\$(dirname "\${BASH_SOURCE[0]}")/$executable"

[[ -r "\$exec" ]] || exit 1

cp "\$exec" ./Makefile

cat > main.c <<EOS
#include <stdio.h>
void utils();
int main() {
    utils();
    printf("Hello from main\\n");
    return 0;
}
EOS

cat > utils.c <<EOS
#include <stdio.h>
void utils() {
    printf("Hello from utils\\n");
}
EOS

while read -r com; do
  exe \$com
done

popd > /dev/null || exit 1
[[ -d "\$rand_dir" ]] && rm -rf "\${rand_dir?}" 
EOF
chmod u+x script.sh

vmt=$(basename "$PWD")
vmt_path="/opt/se2001/$vmt"

[[ -d "$vmt_path" ]] || err "vmt not found at $vmt_path"

test_type="$1"
test_type=${test_type:-"public"}
test_type=${test_type%/}

echo "${test_type^} Test Cases:"
if [[ ! -d "$vmt_path/$test_type" ]]; then
  err "No $test_type test cases found"
fi
tc=0
passed=0
IFS=$'\n'
echo "- Actual Output | Expected Output +"
for test_path in $(find "$vmt_path/$test_type" -type d -name "test_case_*" | sort ); do
  ((tc++))
  echo -n "Test Case $tc: "
  input_path="$test_path/input.txt"
  output_path="$test_path/output.txt"
  if [[ ! -f "$output_path" ]]; then
    echo "Output file for $input_path not found at $output_path"
    continue
  fi
  if diff -U2 --color=always <( ./"script.sh" < "$input_path" | col) <( col < "$output_path" ) ; then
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

