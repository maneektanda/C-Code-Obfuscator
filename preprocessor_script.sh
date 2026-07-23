#!/bin/sh

rename_includes() {
  sed -i '' -e 's/^[^#]*#include <\(.*\)>$/HASH_INCLUDE_SYS("\1");/' $1
  sed -i '' -e 's/^[^#]*#include \"\(.*\)\"$/HASH_INCLUDE_LOCAL("\1");/' $1
}

restore_includes() {
  sed -i '' -e 's/^HASH_INCLUDE_SYS("\([^"]*\)");$/#include <\1>/' $1
  sed -i '' -e 's/^HASH_INCLUDE_LOCAL("\([^"]*\)");$/#include "\1"/' $1
}

preprocess() {
  INFILE=$1
  TEMPFILE=$2.tmp.c
  OUTFILE=$2
  shift
  shift

  MACROS=$@

  cp $INFILE $TEMPFILE
  dos2unix $TEMPFILE
  rename_includes $TEMPFILE
  gcc -P -I"/Users/maneektanda/Library/CloudStorage/OneDrive-QueenslandUniversityofTechnology/Uni/MY-RES 2026/Project/testcasesupport" -E -o $OUTFILE $MACROS $TEMPFILE
  rm -f $TEMPFILE
  restore_includes $OUTFILE
}

preprocess $1 $2/good_$(basename $1) -DOMITBAD -DINCLUDEMAIN
preprocess $1 $2/bad_$(basename $1) -DOMITGOOD -DINCLUDEMAIN
