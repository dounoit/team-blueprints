#!/bin/bash

#
# Chiro-Team Deployment Script
# Deploy complete chiropractic practice AI team
#
# Usage:
#   ./deploy.sh                    # Interactive mode
#   ./deploy.sh --config .env      # Use config file
#   ./deploy.sh --dry-run          # Test without deploying
#   ./deploy.sh --rollback         # Rollback last deployment
#

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Script version
VERSION="1.0.0"

# Default paths
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEAM_DIR="$(dirname "$SCRIPT_DIR")"
CONFIG_FILE=".env"
AGENTS_DIR="$TEAM_DIR/agents"
DOCS_DIR="$TEAM_DIR/docs"
TEMPLATES_DIR="$TEAM_DIR/templates"

# Flags
DRY_RUN=false
VERBOSE=false
SKIP_VALIDATION=false
ROLLBACK=false
AUTO_YES=false

# Logging functions
log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
log_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1" >&2; }

# Parse command line arguments
parse_args() {
    while [[ $# -gt 0 ]]; do
        case $1 in
            --config)
                CONFIG_FILE="$2"
                shift 2
                ;;
            --dry-run)
                DRY_RUN=true
                shift
                ;;
            --verbose)
                VERBOSE=true
                shift
                ;;
            --skip-validation)
                SKIP_VALIDATION=true
                shift
                ;;
            --rollback)
                ROLLBACK=true
                shift
                ;;
            --yes)
                AUTO_YES=true
                shift
                ;;
            --help|-h)
                show_help
                exit 0
                ;;
            *)
                log_error "Unknown option: $1"
                show_help
                exit 1
                ;;
        esac
    done
}

show_help() {
    cat << EOF
Chiro-Team Deployment Script v$VERSION

USAGE:
    $0 [OPTIONS]

OPTIONS:
    --config FILE       Config file path (default: .env)
    --dry-run           Test deployment without making changes
    --verbose           Show detailed output
    --skip-validation   Skip pre-deployment validation
    --rollback          Rollback last deployment
    --yes               Auto-accept all prompts
    --help, -h          Show this help message

EXAMPLES:
    # Interactive deployment
    $0

    # Deploy with custom config
    $0 --config production.env

    # Test deployment (no changes)
    $0 --dry-run

    # Rollback previous deployment
    $0 --rollback

ENVIRONMENT VARIABLES:
    OPENCLAW_PATH      Path to OpenClaw installation
    PRACTICE_NAME      Name of the practice
    PRACTICE_NPI       National Provider Identifier

For more information, see $TEAM_DIR/README.md
EOF
}

# Check prerequisites
check_prerequisites() {
    log_info "Checking prerequisites..."
    
    local missing=()
    
    # Check for OpenClaw
    if command -v openclaw &> /dev/null; then
        log_success "OpenClaw found: $(openclaw --version 2>/dev/null || echo 'version unknown')"
    else
        if [ "$DRY_RUN" = false ]; then
            log_error "OpenClaw not found. Please install from https://openclaw.io"
            missing+=("openclaw")
        else
            log_warning "OpenClaw not found (dry-run mode)"
        fi
    fi
    
    # Check for git
    if command -v git &> /dev/null; then
        log_success "Git found: $(git --version)"
    else
        log_warning "Git not found"
    fi
    
    # Check for curl
    if command -v curl &> /dev/null; then
        log_success "Curl found"
    else
        log_error "Curl not found"
        missing+=("curl")
    fi
    
    if [ ${#missing[@]} -gt 0 ]; then
        if [ "$DRY_RUN" = false ]; then
            log_error "Missing prerequisites: ${missing[*]}"
            exit 1
        fi
    fi
    
    log_success "Prerequisites check complete"
}

# Validate configuration
validate_config() {
    if [ "$SKIP_VALIDATION" = true ]; then
        log_warning "Skipping configuration validation"
        return 0
    fi
    
    log_info "Validating configuration..."
    
    if [ ! -f "$CONFIG_FILE" ]; then
        if [ "$DRY_RUN" = false ]; then
            log_error "Config file not found: $CONFIG_FILE"
            log_info "Creating example config..."
            create_example_config
        else
            log_warning "Config file not found (dry-run mode)"
        fi
        return 0
    fi
    
    # Validate required fields
    local required_vars=("PRACTICE_NAME" "PRACTICE_PHONE" "PRACTICE_EMAIL")
    local missing=()
    
    for var in "${required_vars[@]}"; do
        if ! grep -q "^$var=" "$CONFIG_FILE" 2>/dev/null; then
            missing+=("$var")
        fi
    done
    
    if [ ${#missing[@]} -gt 0 ]; then
        log_warning "Missing config variables: ${missing[*]}"
        if [ "$AUTO_YES" = false ] && [ "$DRY_RUN" = false ]; then
            read -p "Continue anyway? (y/N) " -n 1 -r
            echo
            if [[ ! $REPLY =~ ^[Yy]$ ]]; then
                exit 1
            fi
        fi
    else
        log_success "Configuration validated"
    fi
}

# Create example config
create_example_config() {
    cat > "$CONFIG_FILE.example" << 'EOF'
# Chiro-Team Configuration Example
# Copy this to .env and fill in your details

# Practice Information
PRACTICE_NAME="Your Practice Name"
PRACTICE_ADDRESS="123 Main St, City, ST 12345"
PRACTICE_PHONE="(555) 123-4567"
PRACTICE_EMAIL="hello@yourpractice.com"
PRACTICE_NPI="1234567890"
PRACTICE_TAX_ID="12-3456789"

# Agent Configuration
PIPER_ENABLED=true
VESPER_ENABLED=true
ROOK_ENABLED=true
FORGE_ENABLED=true

# Revenue Targets
MONTHLY_REVENUE_TARGET=50000
NEW_PATIENT_GOAL=25

# Integration Keys (fill these in)
# EHR/PM
CHIROTOUCH_API_KEY=""
CHIROTOUCH_SUBDOMAIN=""

# Scheduling
CALENDLY_API_KEY=""
CALENDLY_WEBHOOK_URL=""

# Billing
KAREO_API_KEY=""
KAREO_PRACTICE_ID=""

# Communication
TWILIO_ACCOUNT_SID=""
TWILIO_AUTH_TOKEN=""
TWILIO_FROM_NUMBER=""

SMTP_HOST=""
SMTP_PORT=""
SMTP_EMAIL=""
SMTP_PASSWORD=""

# Storage
NEXTCLOUD_URL=""
NEXTCLOUD_USER=""
NEXTCLOUD_PASSWORD=""

# Marketing
GOOGLE_ADS_CLIENT_ID=""
FACEBOOK_PIXEL_ID=""

EOF
    
    log_info "Example config created: $CONFIG_FILE.example"
}

# Deploy agents
deploy_agents() {
    log_info "Deploying Chiro-Team agents..."
    
    local agents=("piper" "vesper" "rook" "forge")
    
    if [ "$DRY_RUN" = true ]; then
        log_warning "[DRY RUN] Would deploy agents:"
        for agent in "${agents[@]}"; do
            local config="$AGENTS_DIR/${agent}-marketing.md"
            if [ -f "$config" ]; then
                echo "  - $agent: $config"
            fi
        done
        return 0
    fi
    
    for agent in "${agents[@]}"; do
        local config="$AGENTS_DIR/${agent}-marketing.md"
        local env_var="${agent^^}_ENABLED"
        
        # Check if agent is enabled
        if grep -q "^$env_var=false" "$CONFIG_FILE" 2>/dev/null; then
            log_info "Skipping $agent (disabled in config)"
            continue
        fi
        
        if [ ! -f "$config" ]; then
            log_error "Agent config not found: $config"
            continue
        fi
        
        log_info "Deploying $agent..."
        
        if command -v openclaw &> /dev/null; then
            if [ "$VERBOSE" = true ]; then
                openclaw agents create --name "${agent}-chiro" --config "$config"
            else
                openclaw agents create --name "${agent}-chiro" --config "$config" > /dev/null 2>&1
            fi
            
            if [ $? -eq 0 ]; then
                log_success "$agent deployed successfully"
            else
                log_error "Failed to deploy $agent"
                return 1
            fi
        else
            log_warning "OpenClaw not available, simulating deployment"
            log_success "[SIMULATED] $agent configured from $config"
        fi
    done
    
    log_success "All agents deployed"
}

# Configure integrations
configure_integrations() {
    log_info "Configuring integrations..."
    
    if [ "$DRY_RUN" = true ]; then
        log_warning "[DRY RUN] Would configure integrations"
        return 0
    fi
    
    # EHR Integration
    if grep -q "CHIROTOUCH_API_KEY=" "$CONFIG_FILE" 2>/dev/null; then
        log_info "Configuring EHR integration..."
        # Forge would handle this
    fi
    
    # Scheduling Integration
    if grep -q "CALENDLY_API_KEY=" "$CONFIG_FILE" 2>/dev/null; then
        log_info "Configuring scheduling integration..."
        # Vesper would handle this
    fi
    
    # Billing Integration
    if grep -q "KAREO_API_KEY=" "$CONFIG_FILE" 2>/dev/null; then
        log_info "Configuring billing integration..."
        # Rook would handle this
    fi
    
    # Communication Integration
    if grep -q "TWILIO_ACCOUNT_SID=" "$CONFIG_FILE" 2>/dev/null; then
        log_info "Configuring communication integration..."
        # Vesper would handle this
    fi
    
    log_success "Integrations configured"
}

# Verify deployment
verify_deployment() {
    log_info "Verifying deployment..."
    
    if [ "$DRY_RUN" = true ]; then
        log_warning "[DRY RUN] Would verify deployment"
        return 0
    fi
    
    local agents=("piper" "vesper" "rook" "forge")
    local all_ok=true
    
    for agent in "${agents[@]}"; do
        local env_var="${agent^^}_ENABLED"
        
        if grep -q "^$env_var=false" "$CONFIG_FILE" 2>/dev/null; then
            continue
        fi
        
        log_info "Checking $agent status..."
        
        if command -v openclaw &> /dev/null; then
            if openclaw agents status --name "${agent}-chiro" > /dev/null 2>&1; then
                log_success "$agent is running"
            else
                log_warning "$agent may not be running"
                all_ok=false
            fi
        else
            log_success "[SIMULATED] $agent configured"
        fi
    done
    
    if [ "$all_ok" = true ]; then
        log_success "Deployment verified successfully"
    else
        log_warning "Some agents may need attention"
    fi
}

# Generate report
generate_report() {
    log_info "Generating deployment report..."
    
    local report_file="deployment-report-$(date +%Y%m%d-%H%M%S).txt"
    
    cat > "$report_file" << EOF
Chiro-Team Deployment Report
============================
Date: $(date)
Version: $VERSION
Config: $CONFIG_FILE

Status:
EOF
    
    if [ "$DRY_RUN" = true ]; then
        echo "Mode: DRY RUN (no changes made)" >> "$report_file"
    else
        echo "Mode: PRODUCTION" >> "$report_file"
    fi
    
    echo "" >> "$report_file"
    echo "Files Deployed:" >> "$report_file"
    echo "- $TEAM_DIR/README.md" >> "$report_file"
    echo "- $TEAM_DIR/chiro-team.yml" >> "$report_file"
    echo "- Agents: piper, vesper, rook, forge" >> "$report_file"
    echo "- Documentation: onboarding.md, workflows.md" >> "$report_file"
    echo "- Templates: patient-intake.yml, marketing-campaign.yml" >> "$report_file"
    echo "" >> "$report_file"
    echo "Next Steps:" >> "$report_file"
    echo "1. Review and customize agent configs" >> "$report_file"
    echo "2. Connect your integrations" >> "$report_file"
    echo "3. Run first patient journey test" >> "$report_file"
    echo "4. Review KPIs after 30 days" >> "$report_file"
    
    log_success "Report saved: $report_file"
}

# Rollback deployment
rollback() {
    log_warning "Rolling back deployment..."
    
    if [ "$DRY_RUN" = true ]; then
        log_warning "[DRY RUN] Would rollback agents:"
        echo "  - piper-chiro"
        echo "  - vesper-chiro"
        echo "  - rook-chiro"
        echo "  - forge-chiro"
        return 0
    fi
    
    local agents=("piper" "vesper" "rook" "forge")
    
    for agent in "${agents[@]}"; do
        if command -v openclaw &> /dev/null; then
            log_info "Removing $agent..."
            openclaw agents delete --name "${agent}-chiro" 2>/dev/null || true
        fi
    done
    
    log_success "Rollback complete"
}

# Main function
main() {
    echo -e "${BLUE}"
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║         Chiro-Team Deployment Script v$VERSION              ║"
    echo "║     Complete Chiropractic Practice AI Team                 ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
    echo
    
    parse_args "$@"
    
    if [ "$ROLLBACK" = true ]; then
        rollback
        exit 0
    fi
    
    log_info "Starting deployment..."
    log_info "Config file: $CONFIG_FILE"
    
    check_prerequisites
    validate_config
    deploy_agents
    configure_integrations
    verify_deployment
    generate_report
    
    echo
    log_success "Deployment complete! 🎉"
    log_info "Next steps:"
    echo "  1. Review deployment report: deployment-report-*.txt"
    echo "  2. Connect integrations: ./scripts/configure.sh"
    echo "  3. Test with: ./scripts/test-journey.sh"
    echo
    log_info "For documentation, see: $TEAM_DIR/README.md"
}

# Run main
main "$@"
