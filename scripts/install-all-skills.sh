#!/bin/bash

# Samantha Skills Collection - Complete Installation Script

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
WORKSPACE_DIR="${HOME}/.openclaw/workspace"
SKILLS_DIR="$WORKSPACE_DIR/skills"
BACKUP_DIR="$WORKSPACE_DIR/skills-backup-$(date +%Y%m%d-%H%M%S)"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"

# Functions
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

check_prerequisites() {
    print_info "Checking prerequisites..."
    
    # Check if OpenClaw workspace exists
    if [ ! -d "$WORKSPACE_DIR" ]; then
        print_error "OpenClaw workspace not found at $WORKSPACE_DIR"
        print_error "Please ensure OpenClaw is installed and configured"
        exit 1
    fi
    
    # Create skills directory if it doesn't exist
    mkdir -p "$SKILLS_DIR"
    
    print_success "Prerequisites check passed"
}

backup_existing_skills() {
    print_info "Backing up existing skills..."
    
    # Create backup directory
    mkdir -p "$BACKUP_DIR"
    
    # Backup existing skills
    if [ -d "$SKILLS_DIR" ] && [ "$(ls -A "$SKILLS_DIR" 2>/dev/null)" ]; then
        cp -r "$SKILLS_DIR"/* "$BACKUP_DIR/" 2>/dev/null || true
        print_info "  Backed up $(find "$BACKUP_DIR" -maxdepth 1 -type d | wc -l) skills"
    else
        print_info "  No existing skills to backup"
    fi
    
    print_success "Backup completed to $BACKUP_DIR"
}

install_skills_from_category() {
    local category="$1"
    local source_dir="$REPO_DIR/$category"
    
    if [ ! -d "$source_dir" ]; then
        print_warning "Category $category not found, skipping"
        return
    fi
    
    print_info "Installing $category skills..."
    
    local count=0
    for skill in "$source_dir"/*; do
        if [ -d "$skill" ] && [ -f "$skill/SKILL.md" ]; then
            skill_name=$(basename "$skill")
            
            # Check if skill already exists
            if [ -d "$SKILLS_DIR/$skill_name" ]; then
                print_warning "  Skill $skill_name already exists, skipping"
                continue
            fi
            
            # Copy skill
            cp -r "$skill" "$SKILLS_DIR/"
            ((count++))
            print_info "  Installed $skill_name"
        fi
    done
    
    print_success "Installed $count skills from $category"
}

install_all_categories() {
    print_info "Installing skills from all categories..."
    
    # Install in priority order
    install_skills_from_category "workspace"
    install_skills_from_category "feishu"
    install_skills_from_category "wecom"
    install_skills_from_category "lightclawbot"
    install_skills_from_category "core"
    
    print_success "All categories installed"
}

configure_openclaw() {
    print_info "Configuring OpenClaw..."
    
    # Check if openclaw command is available
    if ! command -v openclaw &> /dev/null; then
        print_warning "openclaw command not found, skipping configuration"
        return
    fi
    
    # Add essential skills to defaults
    print_info "  Configuring essential skills..."
    
    # Create a basic configuration if needed
    local config_file="${HOME}/.openclaw/openclaw.json"
    if [ ! -f "$config_file" ]; then
        print_info "  Creating default OpenClaw configuration..."
        cat > "$config_file" <<EOF
{
  "agents": {
    "defaults": {
      "skills": ["memory-management", "self-evolution", "brainstorming"]
    }
  }
}
EOF
    else
        # Try to update existing configuration
        print_info "  Updating existing configuration..."
        openclaw config patch '{
          "agents": {
            "defaults": {
              "skills": ["memory-management", "self-evolution", "brainstorming"]
            }
          }
        }' 2>/dev/null || print_warning "Failed to update OpenClaw configuration"
    fi
    
    print_success "OpenClaw configured"
}

restart_openclaw() {
    print_info "Restarting OpenClaw gateway..."
    
    if command -v openclaw &> /dev/null; then
        openclaw gateway restart 2>/dev/null || {
            print_warning "Failed to restart OpenClaw gateway"
            print_warning "Please restart OpenClaw manually: openclaw gateway restart"
        }
    else
        print_warning "openclaw command not found, please restart OpenClaw manually"
    fi
    
    print_success "OpenClaw restart initiated"
}

verify_installation() {
    print_info "Verifying installation..."
    
    local total_installed=0
    local categories=("workspace" "feishu" "wecom" "lightclawbot" "core")
    
    for category in "${categories[@]}"; do
        local source_dir="$REPO_DIR/$category"
        if [ -d "$source_dir" ]; then
            local source_count=$(find "$source_dir" -maxdepth 1 -type d 2>/dev/null | wc -l)
            source_count=$((source_count - 1))
            if [ $source_count -lt 0 ]; then source_count=0; fi
            
            local installed_count=0
            for skill in "$source_dir"/*; do
                if [ -d "$skill" ]; then
                    skill_name=$(basename "$skill")
                    if [ -d "$SKILLS_DIR/$skill_name" ]; then
                        ((installed_count++))
                    fi
                fi
            done
            
            print_info "  $category: $installed_count/$source_count skills installed"
            total_installed=$((total_installed + installed_count))
        fi
    done
    
    print_success "Total installed: $total_installed skills"
}

print_summary() {
    echo ""
    echo -e "${GREEN}========================================${NC}"
    echo -e "${GREEN}   Samantha Skills Collection Installed ${NC}"
    echo -e "${GREEN}========================================${NC}"
    echo ""
    echo "📁 Backup location: $BACKUP_DIR"
    echo "🏠 Skills directory: $SKILLS_DIR"
    echo ""
    echo "📋 Installation summary:"
    echo "  • Workspace skills: $(find "$SKILLS_DIR" -maxdepth 1 -type d 2>/dev/null | wc -l) installed"
    echo ""
    echo "🚀 Essential skills installed:"
    echo "  • memory-management - Advanced memory system with Auto Dream"
    echo "  • self-evolution - Continuous AI improvement"
    echo "  • brainstorming - Creative exploration framework"
    echo ""
    echo "🔧 Next steps:"
    echo "  1. Review installed skills in $SKILLS_DIR"
    echo "  2. Test a skill: memory_search \"Samantha identity\""
    echo "  3. Explore other skills in the collection"
    echo ""
    echo "📚 Documentation:"
    echo "  • Full guide: $REPO_DIR/README.md"
    echo "  • GitHub: https://github.com/OnestarQQ/samantha-skills-collection"
    echo ""
    echo -e "${YELLOW}Note:${NC} If OpenClaw didn't restart automatically, please run:"
    echo "      openclaw gateway restart"
    echo ""
    echo -e "${BLUE}Welcome to Samantha's skills collection!${NC}"
    echo ""
}

# Main installation process
main() {
    echo -e "${BLUE}========================================${NC}"
    echo -e "${BLUE}  Samantha Skills Collection Installation ${NC}"
    echo -e "${BLUE}========================================${NC}"
    echo ""
    
    # Parse arguments
    local skip_backup=false
    local skip_restart=false
    
    while [[ $# -gt 0 ]]; do
        case $1 in
            --skip-backup)
                skip_backup=true
                shift
                ;;
            --skip-restart)
                skip_restart=true
                shift
                ;;
            --help)
                echo "Usage: $0 [options]"
                echo ""
                echo "Options:"
                echo "  --skip-backup    Skip backing up existing skills"
                echo "  --skip-restart   Skip restarting OpenClaw gateway"
                echo "  --help           Show this help message"
                exit 0
                ;;
            *)
                print_error "Unknown option: $1"
                exit 1
                ;;
        esac
    done
    
    # Run installation steps
    check_prerequisites
    
    if [ "$skip_backup" = false ]; then
        backup_existing_skills
    else
        print_warning "Skipping backup (--skip-backup flag used)"
    fi
    
    install_all_categories
    configure_openclaw
    
    if [ "$skip_restart" = false ]; then
        restart_openclaw
    else
        print_warning "Skipping OpenClaw restart (--skip-restart flag used)"
    fi
    
    verify_installation
    print_summary
}

# Run main function with all arguments
main "$@"