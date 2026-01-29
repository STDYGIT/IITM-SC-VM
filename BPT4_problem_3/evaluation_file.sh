#!/bin/bash

cat > script.sh << EOF
#!/usr/bin/bash

rm temp_in.txt temp_out.txt &> /dev/null
read -r t_args
cat > temp_in.txt
bash convert_file.sh -i temp_in.txt -o temp_out.txt \$t_args < /dev/null &> /dev/null
cat temp_out.txt
rm temp_in.txt temp_out.txt &> /dev/null

EOF
chmod 755 script.sh


SYNCHRO_ASSIGNMENT_DIR="/opt/se2001/$(basename "$(pwd)")"

TOTAL_PUBLIC_TESTCASES=$(find "$SYNCHRO_ASSIGNMENT_DIR/public" -type d -name "test_case*" | wc -l)
passed_public_testcases=0


evaluate() {
  test_case_dir=$1

  if diff <(./script.sh < "$test_case_dir"/input.txt | col ) <( col < "$test_case_dir"/output.txt); then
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

