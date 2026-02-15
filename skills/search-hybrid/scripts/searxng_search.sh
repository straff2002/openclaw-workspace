#!/bin/bash
# SearXNG Search Script
# Usage: ./searxng_search.sh "query" [--url https://searx.be/search]

set -e

# Configuration
SEARXNG_URL="${SEARXNG_URL:-http://localhost:55510/search}"

# Parse arguments
QUERY="$1"
if [ -z "$QUERY" ]; then
    echo "Usage: $0 \"search query\""
    echo "Environment: SEARXNG_URL (default: http://localhost:55510/search)"
    exit 1
fi

# Shift to handle optional url parameter
if [ "$1" = "--url" ]; then
    SEARXNG_URL="$2"
    QUERY="$3"
fi

# Make request
response=$(curl -s -X POST "$SEARXNG_URL" \
    -H "Content-Type: application/x-www-form-urlencoded" \
    -d "q=${QUERY}&format=json&language=en" 2>/dev/null)

if [ $? -ne 0 ]; then
    echo "Error: Failed to connect to SearXNG at $SEARXNG_URL"
    echo "Make sure SearXNG is running: docker run -d -p 55510:8080 searxng/searxng"
    exit 1
fi

# Pretty print results
echo "$response" | python3 -m json.tool 2>/dev/null || echo "$response"
