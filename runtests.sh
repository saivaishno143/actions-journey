#!/bin/sh
# Stand-in test suite for the cleanup.yml demo.
# Set SIMULATE_FAILURE=true to watch the "Stop test database" step still run after a failure.
set -e
echo "running tests..."
if [ "${SIMULATE_FAILURE:-false}" = "true" ]; then
  echo "simulated test failure"
  exit 1
fi
echo "all tests passed"
