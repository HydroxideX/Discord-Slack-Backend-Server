#!/bin/bash
set -e

# Wait for Rails (web) to be available
echo "Waiting for Rails..."
until curl -s http://web:3000/health_check >/dev/null 2>&1; do
  echo "Waiting for Rails..."
  sleep 2
done
echo "Rails is up, starting Sidekiq..."

bundle exec sidekiq -C config/sidekiq.yml
