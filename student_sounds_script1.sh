#!/bin/bash

# Get current username and paths
USERNAME=$(whoami)
DESKTOP="/Users/${USERNAME}/Desktop"
REMOTE_NAME="student_sounds_sync1"
MOUNT_PATH="${DESKTOP}/Music Sounds"
LOG_FILE="${DESKTOP}/mount_logs.txt"

# Ensure mount point exists
mkdir -p "$MOUNT_PATH"

# Log and attempt mount
echo "[$(date)] Mounting $REMOTE_NAME to $MOUNT_PATH..." | tee -a "$LOG_FILE"
rclone mount "${REMOTE_NAME}:" "$MOUNT_PATH" \
  --vfs-cache-mode writes \
  --daemon

# Check success
if [ $? -ne 0 ]; then
  echo "[$(date)] ❌ FAIL: Could not mount $REMOTE_NAME" | tee -a "$LOG_FILE"
else
  echo "[$(date)] ✅ SUCCESS: Mounted $REMOTE_NAME to $MOUNT_PATH" | tee -a "$LOG_FILE"
fi

