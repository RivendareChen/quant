#!/bin/bash

set -e

echo "Starting MongoDB..."

mongod \
    --dbpath /data/db \
    --bind_ip_all \
    --port 27017 \
    --logpath /var/log/mongodb/mongod.log \
    --fork

echo "Waiting for MongoDB..."

until mongo --quiet --eval "db.adminCommand('ping').ok" >/dev/null 2>&1
do
    sleep 1
done

echo "Initializing database..."

mongo test --quiet --eval '
    ["sessions", "stars", "users"].forEach(function(name) {
        if (!db.getCollectionNames().includes(name)) {
            db.createCollection(name);
            print("Created collection: " + name);
        }
    });
'

echo "MongoDB started."
echo "Node version: $(node -v)"
echo "NPM version: $(npm -v)"
echo "FutuOpenD directory: /root/FutuOpenD"

echo ""
echo "Environment ready."
echo "Run FutuOpenD manually when needed:"
echo "cd /root/FutuOpenD && ./FutuOpenD"
echo ""

exec /bin/bash -i