# RANDOM_STRING=$(cat /dev/urandom | LC_ALL=C tr -dc 'a-zA-Z0-9' | fold -w 10 | head -n 1)
# echo 2\-${RANDOM_STRING}


# #!/bin/sh

# # FILENAME="test_CWE123_bad_file.c"

# # Capture the string
# CWE_ID=$(echo basename $1 | sed -n 's/.*\(CWE[^_]*\).*/\1/p')

# # Use the variable
# echo "The detected vulnerability is: $CWE_ID"
# # Output will be: The detected vulnerability is: CWE123

CSV=test.csv

echo "first_value, second_value, third_value" >> $CSV