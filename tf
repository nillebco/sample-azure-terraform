#!/bin/bash

# Function to display usage
usage() {
    echo "Usage: $0 <terraform-subcommand> [terraform-options]"
    echo "Example: $0 plan -var-file=prod.tfvars"
    exit 1
}

# Check if at least one argument is provided
if [ $# -eq 0 ]; then
    usage
fi

# Load .env file if it exists
if [ -f .env ]; then
    echo "Loading environment variables from .env"
    set -a
    source .env
    set +a
fi

# Execute terraform with all arguments
terraform "$@"
