#!/bin/bash
# ============================================
# setup.sh - Automated project scaffolding
# Week 1: Linux Foundations
# Author: nianat001
# Date: 2026-12-01
# Description: Creates a project directory 
#              structure with status file
# ============================================

# Configuration
APP_NAME="my_cloud_app"

# Main execution
echo "Starting deployment for $APP_NAME..."

# Create application directory
mkdir -p $APP_NAME

# Navigate into it
cd $APP_NAME

# Create status file with content
echo "Server is online!" > status.txt
echo "Deployed on: $(date)" >> status.txt

# Confirmation
echo "Deployment finished successfully!"
echo "Directory created: $(pwd)"
echo "Files inside:"
ls -la
