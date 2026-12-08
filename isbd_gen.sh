#! /bin/bash

# Script requires:
# 1. Installed and running docker engine
# 2. Build dbgen in the root of this repository.
# The docker exec trick find the required tools inside the container itself.

SCALE=1

./dbgen -s ${SCALE} -T c -f
./dbgen -s ${SCALE} -T p -f
./dbgen -s ${SCALE} -T s -f
./dbgen -s ${SCALE} -T d -f
./dbgen -s ${SCALE} -T l -f

mkdir -p tables
mv *.tbl tables

# Set permission to let the UID 999 (postgres docker internal user) write the file
chmod -R 777 tables

docker compose up -d

until docker compose exec db pg_isready -U postgres > /dev/null 2>&1; do
    echo "Postgres still not started"
    sleep 3
done
echo "Postgres running"

docker compose exec db psql -U postgres -a -f /ssb/scripts/denormalize.sql
docker compose down


