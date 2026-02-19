#!/bin/bash

# Deployment Script for DevOps Version Control Project
# This script demonstrates deployment automation practices

set -e  # Exit on error

# Configuration
APP_NAME="DevOps Git Demo"
VERSION="1.0.0"
DEPLOY_DIR="/opt/devops-demo"
LOG_FILE="deploy.log"

# Colors for output (if terminal supports it)
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Logging function
log() {
    echo "[$(date +'%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

# Error handling
error_exit() {
    log "${RED}ERROR: $1${NC}"
    exit 1
}

# Pre-deployment checks
check_prerequisites() {
    log "Checking prerequisites..."
    
    # Check if Python is installed
    if ! command -v python3 &> /dev/null; then
        error_exit "Python3 is not installed"
    fi
    
    # Check if Git is installed
    if ! command -v git &> /dev/null; then
        error_exit "Git is not installed"
    fi
    
    log "${GREEN}All prerequisites met${NC}"
}

# Backup existing deployment
backup_existing() {
    if [ -d "$DEPLOY_DIR" ]; then
        log "Backing up existing deployment..."
        BACKUP_NAME="backup_$(date +%Y%m%d_%H%M%S)"
        mv "$DEPLOY_DIR" "${DEPLOY_DIR}_${BACKUP_NAME}"
        log "Backup created: ${DEPLOY_DIR}_${BACKUP_NAME}"
    fi
}

# Deploy application
deploy_app() {
    log "Starting deployment of $APP_NAME v$VERSION..."
    
    # Create deployment directory
    mkdir -p "$DEPLOY_DIR"
    
    # Copy application files
    cp -r src/ "$DEPLOY_DIR/"
    cp -r docs/ "$DEPLOY_DIR/"
    cp README.md "$DEPLOY_DIR/"
    
    log "Application files copied to $DEPLOY_DIR"
}

# Verify deployment
verify_deployment() {
    log "Verifying deployment..."
    
    # Check if main.py exists
    if [ ! -f "$DEPLOY_DIR/src/main.py" ]; then
        error_exit "Deployment verification failed: main.py not found"
    fi
    
    # Test Python syntax
    if ! python3 -m py_compile "$DEPLOY_DIR/src/main.py"; then
        error_exit "Python syntax check failed"
    fi
    
    log "${GREEN}Deployment verification successful${NC}"
}

# Post-deployment steps
post_deploy() {
    log "Running post-deployment steps..."
    
    # Set permissions
    chmod +x "$DEPLOY_DIR/src/main.py"
    
    # Log deployment info
    echo "Deployed: $APP_NAME" >> "$DEPLOY_DIR/VERSION"
    echo "Version: $VERSION" >> "$DEPLOY_DIR/VERSION"
    echo "Date: $(date)" >> "$DEPLOY_DIR/VERSION"
    
    log "${GREEN}Post-deployment steps completed${NC}"
}

# Main deployment function
main() {
    log "========================================"
    log "Starting Deployment Process"
    log "========================================"
    
    check_prerequisites
    backup_existing
    deploy_app
    verify_deployment
    post_deploy
    
    log "========================================"
    log "${GREEN}Deployment completed successfully!${NC}"
    log "Application deployed to: $DEPLOY_DIR"
    log "========================================"
}

# Execute main function
main "$@"
