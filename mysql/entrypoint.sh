#!/bin/bash
set -e

/opt/mssql/bin/sqlservr &

echo "Waiting for SQL Server to start..."
sleep 30

/opt/mssql-tools18/bin/sqlcmd \
  -S localhost \
  -U SA \
  -P "$SA_PASSWORD" \
  -C \
  -i /init.sql

wait
