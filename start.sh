#!/bin/bash

if [ ! -f .env ]; then
    echo \
    "MARIADB_ROOT_PASSWORD=$(tr -dc A-Za-z0-9 </dev/urandom | head -c 13; echo)
MARIADB_PASSWORD=$(tr -dc A-Za-z0-9 </dev/urandom | head -c 13; echo)
WORDPRESS_URL=$1" \
    >> .env
fi

docker compose up -d && docker compose logs -f
