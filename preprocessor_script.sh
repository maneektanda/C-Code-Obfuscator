#!/bin/sh

rename_includes_statements() {
  sed -i '' -e 's/^[^#]*#include <\(.*\)>$/HASH_INCLUDE_SYS("\1");/' "$1"
  sed -i '' -e 's/^[^#]*#include \"\(.*\)\"$/HASH_INCLUDE_LOCAL("\1");/' "$1"
}

restore_includes_statements() {
  sed -i '' -e 's/^HASH_INCLUDE_SYS("\([^"]*\)");$/#include <\1>/' "$1"
  sed -i '' -e 's/^HASH_INCLUDE_LOCAL("\([^"]*\)");$/#include "\1"/' "$1"
}

# preprocess() {
#   INFILE=$1
#   TEMPFILE=$2.tmp.c
#   OUTFILE=$2
#   shift
#   shift

#   MACROS=$@

#   cp $INFILE $TEMPFILE
#   dos2unix $TEMPFILE
#   rename_includes_statements $TEMPFILE
#   gcc -P -E -o $OUTFILE $MACROS $TEMPFILE
#   rm -f $TEMPFILE
#   restore_includes_statements $OUTFILE
# }

# preprocess $1 $2/good_$(basename $1) -DOMITBAD -DINCLUDEMAIN
# preprocess $1 $2/bad_$(basename $1) -DOMITGOOD -DINCLUDEMAIN

preprocess() {
  INFILE="$1"
  TEMPFILE="$2.tmp.c"
  TARGET_FOLDER="/Users/maneektanda/Library/CloudStorage/OneDrive-QueenslandUniversityofTechnology/Uni/MY-RES 2026/Project/Juliet_Tests/CWE121_Stack_Based_Buffer_Overflow/split_files"
  OUTFILE="${TARGET_FOLDER}/$2"
  shift
  shift

  MACROS=$@

  cp "$INFILE" "$TEMPFILE"
  dos2unix "$TEMPFILE"
  rename_includes_statements "$TEMPFILE"
  gcc -P -E -o "$OUTFILE" "$MACROS" "$TEMPFILE"
  rm -f "$TEMPFILE"
  restore_includes_statements "$OUTFILE"
}

RANDOM_NAME=$(cat /dev/urandom | LC_ALL=C tr -dc 'a-zA-Z0-9' | fold -w 10 | head -n 1)
GOOD_NAME="1-$RANDOM_NAME.c"
BAD_NAME="2-$RANDOM_NAME.c"

# create the files
# test file-
# /Users/maneektanda/Library/CloudStorage/OneDrive-QueenslandUniversityofTechnology/Uni/MY-RES 2026/Project/Juliet_Tests/CWE121_Stack_Based_Buffer_Overflow/original_files/CWE121_Stack_Based_Buffer_Overflow__char_type_overrun_memcpy_01.c

# target folder-
# /Users/maneektanda/Library/CloudStorage/OneDrive-QueenslandUniversityofTechnology/Uni/MY-RES 2026/Project/Juliet_Tests/CWE121_Stack_Based_Buffer_Overflow/split_files


# get CWE error for bad cases-
# CWE_ID=$(echo "$(basename "$1")" | sed -n 's/.*\(CWE[^_]*\).*/\1/p')
CWE_ID=$(echo $1 | sed -n 's/.*\(CWE[^_]*\).*/\1/p')



# create a new file with random name + 1 or 2 at front
# write the good to 1
# write the bad to 2


preprocess "$1" "$GOOD_NAME" -DOMITBAD -DINCLUDEMAIN
preprocess "$1" "$BAD_NAME" -DOMITGOOD -DINCLUDEMAIN
