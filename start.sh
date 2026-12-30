#!/bin/bash
#!/usr/bin/env bash
set -e

# Load ROS2 environment
source /opt/ros/humble/setup.bash

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

setsid /bin/python3 "$SCRIPT_DIR/bin/run.py" &
PY_PID=$!

setsid "$SCRIPT_DIR/bin/toolbox" &
TOOLBOX_PID=$!

echo "[INFO] Python PID: $PY_PID"
echo "[INFO] Toolbox PID: $TOOLBOX_PID"

# Cleanup function
cleanup() {
    trap - EXIT HUP INT TERM

    echo "[INFO] Stopping programs..."

    # graceful shutdown
    kill -INT -- "-$PY_PID" "-$TOOLBOX_PID" 2>/dev/null || true

    sleep 5

    # terminate remaining processes
    kill -TERM -- "-$PY_PID" "-$TOOLBOX_PID" 2>/dev/null || true

    sleep 2

    # force termination
    kill -KILL -- "-$PY_PID" "-$TOOLBOX_PID" 2>/dev/null || true

    wait 2>/dev/null || true

    echo "[INFO] Shutdown complete."
}

# Handle exit signals
trap cleanup EXIT
trap 'exit 129' HUP
trap 'exit 130' INT
trap 'exit 143' TERM

wait

