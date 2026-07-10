#!/bin/bash

# Navigate to the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

PORT=8000
URL="http://localhost:$PORT/fetch.html"

# Helper function to open the browser automatically
open_browser() {
    sleep 1 # Give the server a moment to spin up
    if command -v xdg-open > /dev/null; then
        xdg-open "$URL"
    elif command -v sensible-browser > /dev/null; then
        sensible-browser "$URL"
    else
        echo "Please open your browser and navigate to: $URL"
    fi
}

# Start browser opening process in the background
open_browser &

# Check for Python 3 (most common on Linux)
if command -v python3 > /dev/null; then
    echo "Serving at $URL (using Python 3)..."
    python3 -m http.server $PORT

# Check for Node.js / npx
elif command -v npx > /dev/null; then
    echo "Serving at $URL (using Node.js)..."
    npx serve -l $PORT

# Check for PHP
elif command -v php > /dev/null; then
    echo "Serving at $URL (using PHP)..."
    php -S localhost:$PORT

# Check for Python 2 (legacy fallback)
elif command -v python > /dev/null; then
    echo "Serving at $URL (using Python 2)..."
    python -m SimpleHTTPServer $PORT

else
    echo "Error: No suitable environment found. Please install Python, Node.js, or PHP to serve the file."
    exit 1
fi
