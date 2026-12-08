#! /bin/bash

SCALE=1

mkdir -p tables

./dbgen -s ${SCALE} -T c -f
./dbgen -s ${SCALE} -T p -f
./dbgen -s ${SCALE} -T s -f
./dbgen -s ${SCALE} -T d -f
./dbgen -s ${SCALE} -T l -f

mv *.tbl tables

