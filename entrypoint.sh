#!/bin/sh
set -e

cat <<EOF > /app/thready.json
{
  "token": "${BOT_TOKEN}",
  "sql": {
    "host": "${DB_HOST}",
    "port": ${DB_PORT},
    "user": "${DB_USER}",
    "pass": "${DB_PASSWORD}",
    "database": "${DB_DATABASE}"
  }
}
EOF

exec java -jar /app/thready.jar
