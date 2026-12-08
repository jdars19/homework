#!/usr/bin/env bash
set -euo pipefail

config_file="$repo_root/task-2-configuration/service.conf" 
#setting up full relative path to config file

if [[ ! -f "$config_file" ]]; then
    printf 'Error: configuration file not found: %s\n' "$config_file" >&2
    exit 1
fi

source "$config_file"

echo "Service: $SERVICE_NAME"
echo "Environment: $ENVIRONMENT"