#!/bin/bash
# ============================================
# network_check.sh - Network diagnostics
# Week 1: Linux Foundations
# Author: nianat001
# Date: 2026-12-01
# Description: Displays public IP and 
#              basic network information
# ============================================

echo "=============================="
echo "  NETWORK DIAGNOSTICS"
echo "=============================="
echo ""

# Get public IP
echo "📡 Checking network..."
PUBLIC_IP=$(curl -s ifconfig.me)
echo "🌐 My public IP is: $PUBLIC_IP"

# Get local hostname
echo "💻 Hostname: $(hostname)"

# Get current user
echo "👤 Current user: $(whoami)"

echo ""
echo "✅ Network check complete!"
echo "=============================="
