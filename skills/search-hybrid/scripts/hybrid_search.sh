#!/bin/bash
# Hybrid Search Script - Runs both Perplexity and SearXNG, compares results
# Usage: ./hybrid_search.sh "query"

set -e

QUERY="$1"
if [ -z "$QUERY" ]; then
    echo "Usage: $0 \"search query\""
    exit 1
fi

echo "=========================================="
echo "HYBRID SEARCH: $QUERY"
echo "=========================================="
echo ""

# Check if Perplexity is available
if [ -n "$PERPLEXITY_API_KEY" ]; then
    echo ">>> PERPLEXITY SEARCH"
    echo "------------------------------------------"
    # Use perplexity search
    SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
    if [ -f "$SCRIPT_DIR/perplexity_search.sh" ]; then
        "$SCRIPT_DIR/perplexity_search.sh" "$QUERY" 2>/dev/null || echo "Perplexity search failed"
    else
        echo "Perplexity script not found, using skill"
    fi
    echo ""
else
    echo ">>> PERPLEXITY (not configured)"
    echo "------------------------------------------"
    echo "Set PERPLEXITY_API_KEY to enable"
    echo ""
fi

# Check if SearXNG is available
echo ">>> SEARXNG SEARCH"
echo "------------------------------------------"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
if [ -f "$SCRIPT_DIR/searxng_search.sh" ]; then
    "$SCRIPT_DIR/searxng_search.sh" "$QUERY" 2>/dev/null || echo "SearXNG search failed"
else
    echo "SearXNG script not found"
fi
echo ""

echo "=========================================="
echo "SEARCH COMPLETE"
echo "=========================================="
