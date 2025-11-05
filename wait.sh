#!/bin/bash
set -e

echo "Waiting for MySQL (permissive check)..."
# Use PREFERRED so client will connect with SSL if available but won't fail on self-signed cert.
until mysql -h "$DATABASE_HOST" -u "$DATABASE_USER" -p"$DATABASE_PASSWORD" "$DATABASE_NAME" --ssl=0 -e "SELECT 1" >/dev/null 2>&1; do
    echo "Waiting for MySQL!"
  sleep 2
done
echo "MySQL is up!"


echo "Waiting for Elasticsearch..."
until curl -s "${ELASTICSEARCH_HOST:-http://elasticsearch:9200}/_cluster/health" | grep -q '"status":"yellow"\|"status":"green"'; do
  sleep 1
done
echo "Elasticsearch is up!"



# Create only development DB and run migrations as development user (avoid trying to create test DB)
echo "Ensuring development schema..."
RAILS_ENV=development bundle exec rails db:create db:migrate

# Create ES index AFTER migrations so the table exists
echo "Creating Elasticsearch index and importing (development only)..."
RAILS_ENV=development bundle exec rails runner "Message.__elasticsearch__.create_index! force: true; Message.import" || true

# Start Rails
rm -f tmp/pids/server.pid
bundle exec rails s -b '0.0.0.0'
