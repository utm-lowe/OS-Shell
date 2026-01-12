#!/bin/bash
function shellRun {
    $1 <<EOF
ls > y
cat < y | sort | uniq | wc > y1
cat y1
rm y1
ls |  sort | uniq | wc
rm y
EOF
}

# build the shell
make sh

# run the shell
shellRun ./sh > .test/myshell.out 2>&1
shellRun /bin/sh > .test/sysshell.out 2>&1
diff .test/myshell.out .test/sysshell.out
if [ $? -eq 0 ]; then
    echo "TEST PASSED"
    exit 0
else
    echo "TEST FAILED"
    exit 1
fi