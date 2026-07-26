#!/bin/sh

# renames all #include statements
rename_includes_statements() {
    sed -i '' -e 's/^[^#]*#include <\(.*\)>$/HASH_INCLUDE_SYS("\1");/' "$1"
    sed -i '' -e 's/^[^#]*#include \"\(.*\)\"$/HASH_INCLUDE_LOCAL("\1");/' "$1"
}

# restores all #include statements
restore_includes_statements() {
    sed -i '' -e 's/^HASH_INCLUDE_SYS("\([^"]*\)");$/#include <\1>/' "$1"
    sed -i '' -e 's/^HASH_INCLUDE_LOCAL("\([^"]*\)");$/#include "\1"/' "$1"
}

# creates the good or bad version of a c file
preprocess() {
    INFILE=$1
    TEMPFILE=$3/$2.tmp.c
    OUTFILE=$3/$2
    shift
    shift
    shift

    MACROS=$@

    cp $INFILE $TEMPFILE
    dos2unix $TEMPFILE
    rename_includes_statements $TEMPFILE
    gcc -P -E -o $OUTFILE $MACROS $TEMPFILE
    rm -f $TEMPFILE
    restore_includes_statements $OUTFILE
}


# variable for the subfolder location in the git repo
TESTS=$1

# get the folder name
FOLDER_NAME=$(echo $TESTS | sed 's#^testcases/##')

# get the specific CWE ID for these tests
CWE_ID=$(echo $TESTS | sed -n 's/.*\(CWE[^_]*\).*/\1/p')

# create a new directory to put the original tests in
# (-p ensures any required parent folders are also created i.e. $CWE_ID is also created here)
mkdir -p ../Juliet_Tests/$FOLDER_NAME/1_original_tests

# download the tests, this will create a folder called "testcases"4
#git sparse-checkout add "$TESTS"
git fetch juliet_test_suite master
#git reset --mixed origin/master >/dev/null
#git checkout juliet_test_suite/master -- "$TESTS"

git archive juliet_test_suite/master "$TESTS" | tar -x -C ../Juliet_Tests/$FOLDER_NAME/1_original_tests --strip-components=3


# # move the tests into the new folder and delete the old empty folder
# mv "../Juliet_Tests/$CWE_ID/1_original_tests/$TESTS"/* ../Juliet_Tests/$CWE_ID/1_original_tests
# rm -rf ../Juliet_Tests/$CWE_ID/testcases

# Remove files that are not type .c and don't end in a number
LC_ALL=C find ../Juliet_Tests/$FOLDER_NAME/1_original_tests -maxdepth 1 -type f ! -name '*[0-9].c' -delete



# create a new directory to put the split tests in
mkdir -p ../Juliet_Tests/$FOLDER_NAME/2_split_tests

# check if expected_results.csv exists
if [ ! -f "../Juliet_Tests/$FOLDER_NAME/expected_results.csv" ]; then
    # doesn't exist, therefore create file and add column headers
    echo "New Test Name,Original Test Name,CWE ID ("Good" for no vulnerability)" > "../Juliet_Tests/$FOLDER_NAME/expected_results.csv"
fi

# preprocess needs, the original file, good name, bad name, result

for original_test_file in "../Juliet_Tests/$FOLDER_NAME/1_original_tests"/*; do
    # generate a random string 10 characters long, use this to create the good and bad file names
    RANDOM_NAME=$(cat /dev/urandom | LC_ALL=C tr -dc 'a-zA-Z0-9' | fold -w 10 | head -n 1)
    GOOD_NAME="${RANDOM_NAME}_1.c"
    BAD_NAME="${RANDOM_NAME}_2.c"

    preprocess $original_test_file $GOOD_NAME ../Juliet_Tests/$FOLDER_NAME/2_split_tests -DOMITBAD -DINCLUDEMAIN
    echo "$GOOD_NAME,$(basename "$original_test_file"),Good" >> "../Juliet_Tests/$FOLDER_NAME/expected_results.csv"

    preprocess $original_test_file $BAD_NAME ../Juliet_Tests/$FOLDER_NAME/2_split_tests -DOMITGOOD -DINCLUDEMAIN
    echo "$BAD_NAME,$(basename "$original_test_file"),$CWE_ID" >> "../Juliet_Tests/$FOLDER_NAME/expected_results.csv"
done


# create a new directory to put the obfuscated split tests in
mkdir -p ../Juliet_Tests/$FOLDER_NAME/3_obfuscated_split_tests
python3 obfuscator.py "../Juliet_Tests/$FOLDER_NAME/2_split_tests" "../Juliet_Tests/$FOLDER_NAME/3_obfuscated_split_tests"
