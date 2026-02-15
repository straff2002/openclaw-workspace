#!/bin/bash
# Session Compression Script
# Compresses session conversation history by summarizing older messages

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
WORKSPACE="${WORKSPACE:-$HOME/.openclaw/workspace}"
SESSION_DIR="${1:-$HOME/.openclaw/sessions}"

# Configuration
KEEP_RECENT="${KEEP_LAST:-10}"
MAX_TOKENS="${MAX_TOKENS:-4000}"
MODEL="${SUMMARY_MODEL:-minimax/MiniMax-M2.5}"

echo "=========================================="
echo "SESSION COMPRESSION"
echo "=========================================="
echo "Keep recent: $KEEP_RECENT messages"
echo "Max tokens: $MAX_TOKENS"
echo ""

# Find most recent session
LATEST_SESSION=$(ls -t "$SESSION_DIR" 2>/dev/null | head -1)
if [ -z "$LATEST_SESSION" ]; then
    echo "No sessions found"
    exit 1
fi

SESSION_PATH="$SESSION_DIR/$LATEST_SESSION"
echo "Session: $LATEST_SESSION"
echo ""

# Check for transcript file
TRANSCRIPT="$SESSION_PATH/transcript.jsonl"
if [ ! -f "$TRANSCRIPT" ]; then
    TRANSCRIPT="$SESSION_PATH/messages.jsonl"
fi

if [ ! -f "$TRANSCRIPT" ]; then
    echo "No transcript found in $SESSION_PATH"
    ls -la "$SESSION_PATH"
    exit 1
fi

# Count messages
MSG_COUNT=$(wc -l < "$TRANSCRIPT")
echo "Total messages: $MSG_COUNT"

if [ "$MSG_COUNT" -le "$KEEP_RECENT" ]; then
    echo "Session is short enough, no compression needed"
    exit 0
fi

# Split into recent and to-summarize
TEMP_DIR="/tmp/session_compress_$$"
mkdir -p "$TEMP_DIR"

tail -n +$((KEEP_RECENT + 1)) "$TRANSCRIPT" > "$TEMP_DIR/to_summarize.jsonl"
tail -n "$KEEP_RECENT" "$TRANSCRIPT" > "$TEMP_DIR/recent.jsonl"

TO_SUMMARIZE_COUNT=$(wc -l < "$TEMP_DIR/to_summarize.jsonl")
echo "Messages to summarize: $TO_SUMMARIZE_COUNT"
echo ""

# Create summarization prompt
SUMMARY_PROMPT="Summarize this conversation concisely, preserving:
- Key decisions and conclusions
- Important facts and preferences
- Current task status
- Any important context for future turns

Format as a continuous paragraph."

echo ">>> Calling LLM to summarize..."
# This is a placeholder - actual implementation would use OpenClaw's API
# For now, just report what would happen
echo "SUMMARY_PROMPT: $SUMMARY_PROMPT"
echo ""
echo "To summarize: $TO_SUMMARIZE_COUNT messages"
echo ""
echo "Note: Full implementation requires OpenClaw API integration"
echo "      Currently shows the concept only"

# Cleanup
rm -rf "$TEMP_DIR"

echo ""
echo "=========================================="
echo "COMPRESSION COMPLETE (placeholder)"
echo "=========================================="
