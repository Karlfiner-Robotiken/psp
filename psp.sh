#!/bin/bash
# ============================================
# PSP - Problem Solving Paradigm
# Created by: Frankline Rono
# Termux Edition with Enhanced Features
# Version: 3.0.0 "Rono Edition"
# ============================================

# Color definitions
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
BOLD='\033[1m'
DIM='\033[2m'
BLINK='\033[5m'
NC='\033[0m'

# Background colors
BG_RED='\033[41m'
BG_GREEN='\033[42m'
BG_YELLOW='\033[43m'
BG_BLUE='\033[44m'
BG_MAGENTA='\033[45m'
BG_CYAN='\033[46m'

# Global variables
PSP_HOME="$HOME/.psp"
CONFIG_FILE="$PSP_HOME/config.json"
TGPT_PATH="$PSP_HOME/tgpt"
HISTORY_FILE="$PSP_HOME/history.json"
PROBLEMS_FILE="$PSP_HOME/problems.json"
SOLUTIONS_FILE="$PSP_HOME/solutions.json"
LOG_FILE="$PSP_HOME/psp.log"
SESSION_FILE="$PSP_HOME/session.json"
VERSION="3.0.0"
AUTHOR="Frankline Rono"

# Session state
declare -A SESSION_STATE
SESSION_STATE['mode']="interactive"
SESSION_STATE['active']="true"
SESSION_STATE['context']=""
SESSION_STATE['problem_count']=0

# ============================================
# FRANKLINE RONO BANNER
# ============================================

display_banner() {
    clear
    echo -e "${CYAN}${BOLD}"
    cat << "EOF"
╔══════════════════════════════════════════════════════════════════════╗
║                                                                      ║
║  ██████╗ ██████╗  ██████╗ ██████╗ ██╗     ███████╗███╗   ███╗        ║
║  ██╔══██╗██╔══██╗██╔═══██╗██╔══██╗██║     ██╔════╝████╗ ████║        ║
║  ██████╔╝██████╔╝██║   ██║██████╔╝██║     █████╗  ██╔████╔██║        ║
║  ██╔═══╝ ██╔══██╗██║   ██║██╔══██╗██║     ██╔══╝  ██║╚██╔╝██║        ║
║  ██║     ██║  ██║╚██████╔╝██████╔╝███████╗███████╗██║ ╚═╝ ██║        ║
║  ╚═╝     ╚═╝  ╚═╝ ╚═════╝ ╚═════╝ ╚══════╝╚══════╝╚═╝     ╚═╝        ║
║                                                                      ║
║  ███████╗ ██████╗ ██╗    ██╗   ██╗████████╗██╗ ██████╗ ███╗   ██╗    ║
║  ██╔════╝██╔═══██╗██║    ██║   ██║╚══██╔══╝██║██╔═══██╗████╗  ██║    ║
║  ███████╗██║   ██║██║    ██║   ██║   ██║   ██║██║   ██║██╔██╗ ██║    ║
║  ╚════██║██║   ██║██║    ██║   ██║   ██║   ██║██║   ██║██║╚██╗██║    ║
║  ███████║╚██████╔╝███████╗╚██████╔╝   ██║   ██║╚██████╔╝██║ ╚████║   ║
║  ╚══════╝ ╚═════╝ ╚══════╝ ╚═════╝    ╚═╝   ╚═╝ ╚═════╝ ╚═╝  ╚═══╝   ║
║                                                                      ║
║  ██████╗  █████╗ ██████╗  █████╗ ██████╗ ██╗ ██████╗ ███╗   ███╗     ║
║  ██╔══██╗██╔══██╗██╔══██╗██╔══██╗██╔══██╗██║██╔════╝ ████╗ ████║     ║
║  ██████╔╝███████║██████╔╝███████║██║  ██║██║██║  ███╗██╔████╔██║     ║
║  ██╔═══╝ ██╔══██║██╔══██╗██╔══██║██║  ██║██║██║   ██║██║╚██╔╝██║     ║
║  ██║     ██║  ██║██║  ██║██║  ██║██████╔╝██║╚██████╔╝██║ ╚═╝ ██║     ║
║  ╚═╝     ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝╚═════╝ ╚═╝ ╚═════╝ ╚═╝     ╚═╝     ║
║                                                                      ║
╚══════════════════════════════════════════════════════════════════════╝
EOF
    echo -e "${NC}"
    echo -e "${BOLD}${WHITE}                    ⚡ Powered by tgpt Engine v3.0.0 ⚡${NC}"
    echo -e "${CYAN}                    Created by: ${BOLD}${YELLOW}Frankline Rono${NC}"
    echo -e "${DIM}                    \"Transforming Problems into Solutions\"${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

display_mini_banner() {
    echo -e "${CYAN}${BOLD}"
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║  ██████╗ ███████╗██████╗  |  Created by: Frankline Rono      ║"
    echo "║  ██╔══██╗██╔════╝██╔══██╗ |  Problem Solving Paradigm        ║"
    echo "║  ██████╔╝███████╗██████╔╝ |  ${WHITE}PSP Interactive Mode${CYAN}  ║"
    echo "║  ██╔═══╝ ╚════██║██╔═══╝  |  v${VERSION} - Rono Edition      ║"
    echo "║  ██║     ███████║██║      |  $(date '+%Y-%m-%d %H:%M')       ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

# ============================================
# UTILITY FUNCTIONS
# ============================================

log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

print_status() {
    local status=$1
    local message=$2
    case $status in
        "success") echo -e "${GREEN}[✓]${NC} $message" ;;
        "error") echo -e "${RED}[✗]${NC} $message" ;;
        "warning") echo -e "${YELLOW}[!]${NC} $message" ;;
        "info") echo -e "${CYAN}[*]${NC} $message" ;;
        "question") echo -e "${MAGENTA}[?]${NC} $message" ;;
        "problem") echo -e "${RED}[P]${NC} $message" ;;
        "solution") echo -e "${GREEN}[S]${NC} $message" ;;
        "command") echo -e "${YELLOW}[>]${NC} $message" ;;
    esac
    log_message "$message"
}

animate_loading() {
    local message=$1
    local pid=$2
    local spin='-\|/'
    local i=0
    while kill -0 $pid 2>/dev/null; do
        i=$(( (i+1) % 4 ))
        printf "\r${CYAN}[%c]${NC} %s" "${spin:$i:1}" "$message"
        sleep 0.1
    done
    printf "\r${GREEN}[✓]${NC} %s\n" "$message"
}

check_dependencies() {
    local deps=("curl" "jq" "wget" "git" "python" "node" "figlet" "toilet" "cowsay" "lolcat")
    local missing=()
    
    for dep in "${deps[@]}"; do
        if ! command -v $dep &> /dev/null; then
            missing+=($dep)
        fi
    done
    
    if [ ${#missing[@]} -gt 0 ]; then
        print_status "warning" "Missing dependencies: ${missing[*]}"
        print_status "info" "Installing required packages..."
        pkg install -y "${missing[@]}" 2>/dev/null
    fi
}

# ============================================
# INSTALLATION MODULE
# ============================================

install_psp() {
    clear
    echo -e "${CYAN}${BOLD}"
    toilet -f mono12 "PSP" | lolcat
    echo -e "${NC}"
    echo -e "${BOLD}${WHITE}Problem Solving Paradigm - Installation Wizard${NC}"
    echo -e "${YELLOW}Created by: Frankline Rono${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"
    
    # Create PSP directory structure
    print_status "info" "Creating PSP directory structure..."
    mkdir -p "$PSP_HOME"/{bin,logs,problems,solutions,templates,web,modules,sessions}
    
    # Update packages
    print_status "info" "Updating package repositories..."
    pkg update -y > /dev/null 2>&1 &
    animate_loading "Updating packages..." $!
    
    # Install dependencies
    print_status "info" "Installing system dependencies..."
    pkg install -y curl wget jq git python nodejs termux-api figlet toilet cowsay lolcat > /dev/null 2>&1 &
    animate_loading "Installing dependencies..." $!
    
    # Install tgpt engine
    install_tgpt
    
    # Create default configuration
    create_default_config
    
    # Create problem-solving templates
    create_problem_templates
    
    # Create web dashboard
    create_web_dashboard
    
    # Create shortcuts
    create_shortcuts
    
    # Setup Python modules
    setup_python_modules
    
    echo ""
    print_status "success" "PSP Installation Complete!"
    echo -e "${GREEN}"
    cowsay -f tux "Welcome to PSP by Frankline Rono! Type 'psp' to start."
    echo -e "${NC}"
    read -p "Press Enter to continue..."
}

install_tgpt() {
    print_status "info" "Installing tgpt AI engine..."
    
    if command -v tgpt &> /dev/null; then
        print_status "success" "tgpt is already installed"
        return
    fi
    
    # Install Go if not present
    if ! command -v go &> /dev/null; then
        print_status "info" "Installing Go..."
        pkg install -y golang > /dev/null 2>&1
    fi
    
    # Try to install via go
    if go install github.com/aandrew-me/tgpt/v2@latest 2>/dev/null; then
        cp "$HOME/go/bin/tgpt" "$TGPT_PATH"
        chmod +x "$TGPT_PATH"
        print_status "success" "tgpt installed via Go"
    else
        # Fallback: Download precompiled binary
        print_status "info" "Downloading precompiled tgpt..."
        local arch=$(uname -m)
        local tgpt_url=""
        
        case $arch in
            "aarch64") tgpt_url="https://github.com/aandrew-me/tgpt/releases/latest/download/tgpt-linux-arm64" ;;
            "armv7l") tgpt_url="https://github.com/aandrew-me/tgpt/releases/latest/download/tgpt-linux-arm" ;;
            *) tgpt_url="https://github.com/aandrew-me/tgpt/releases/latest/download/tgpt-linux-amd64" ;;
        esac
        
        wget -O "$TGPT_PATH" "$tgpt_url" 2>/dev/null &
        animate_loading "Downloading tgpt..." $!
        chmod +x "$TGPT_PATH"
    fi
    
    # Create symlink
    ln -sf "$TGPT_PATH" "$PREFIX/bin/tgpt"
}

create_default_config() {
    cat > "$CONFIG_FILE" << EOF
{
    "version": "$VERSION",
    "author": "$AUTHOR",
    "provider": "auto",
    "model": "auto",
    "temperature": 0.7,
    "max_tokens": 4096,
    "interactive_mode": true,
    "problem_mode": "analyze",
    "thinking_style": "systematic",
    "solution_format": "detailed",
    "web_search": false,
    "auto_save": true,
    "history_size": 100,
    "theme": "cyber",
    "animation": true,
    "sound": false,
    "api_keys": {
        "openai": "",
        "gemini": "",
        "anthropic": ""
    },
    "shortcuts": {
        "analyze": "a",
        "debug": "d",
        "design": "ds",
        "optimize": "o",
        "innovate": "i",
        "learn": "l"
    },
    "custom_prompts": {
        "analyze": "You are an expert problem analyzer...",
        "debug": "You are a senior debugging specialist...",
        "design": "You are a solution architect...",
        "optimize": "You are a performance optimization expert...",
        "innovate": "You are a creative innovation consultant...",
        "learn": "You are a knowledge acquisition specialist..."
    }
}
EOF
}

create_problem_templates() {
    # Advanced Analysis Template
    cat > "$PSP_HOME/templates/analyze.md" << 'EOF'
# 🔍 Problem Analysis Framework
## Created by: Frankline Rono

### 1. Problem Statement
**What is the problem?**
[Provide clear, concise problem statement]

### 2. Context & Background
**Environment:**
- System/Platform:
- Version:
- Dependencies:
- Recent Changes:

### 3. Root Cause Analysis
**5 Whys Method:**
1. Why? → [Answer]
2. Why? → [Answer]
3. Why? → [Answer]
4. Why? → [Answer]
5. Why? → [Root Cause]

**Fishbone Diagram Categories:**
- People: [Factors]
- Process: [Factors]
- Technology: [Factors]
- Environment: [Factors]

### 4. Impact Assessment
| Area | Severity | Impact Description |
|------|----------|-------------------|
| Technical | High/Med/Low | |
| Business | High/Med/Low | |
| User | High/Med/Low | |

### 5. Solution Criteria
- Must Have:
- Should Have:
- Nice to Have:
EOF
}

setup_python_modules() {
    # Create PSP Python module for advanced features
    cat > "$PSP_HOME/modules/psp_core.py" << 'EOF'
#!/usr/bin/env python3
"""
PSP Core Module - Problem Solving Paradigm
Created by: Frankline Rono
"""

import json
import os
import sys
from datetime import datetime

class PSPCore:
    def __init__(self):
        self.home = os.path.expanduser("~/.psp")
        self.config = self.load_config()
        
    def load_config(self):
        with open(f"{self.home}/config.json") as f:
            return json.load(f)
    
    def save_config(self):
        with open(f"{self.home}/config.json", 'w') as f:
            json.dump(self.config, f, indent=2)
    
    def analyze_problem(self, problem, mode="analyze"):
        """Analyze problem using specified mode"""
        # Implementation for problem analysis
        pass
    
    def generate_report(self, problem, solution, mode):
        """Generate detailed solution report"""
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        report = f"""# PSP Solution Report
**Date:** {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}
**Mode:** {mode}
**Generated by:** Frankline Rono's PSP

## Problem
{problem}

## Solution
{solution}

## Metadata
- PSP Version: {self.config['version']}
- Provider: {self.config['provider']}
- Model: {self.config['model']}
"""
        return report

if __name__ == "__main__":
    psp = PSPCore()
    print("PSP Core Module by Frankline Rono")
EOF
}

create_web_dashboard() {
    cat > "$PSP_HOME/web/index.html" << 'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PSP - Problem Solving Paradigm by Frankline Rono</title>
    <style>
        :root {
            --primary: #6c63ff;
            --secondary: #2d2b55;
            --success: #00ff88;
            --danger: #ff4757;
            --warning: #ffa502;
            --dark: #0a0a1a;
            --light: #f0f0f0;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', 'Courier New', monospace;
            background: linear-gradient(135deg, #0a0a1a 0%, #1a1a2e 50%, #16213e 100%);
            color: var(--light);
            min-height: 100vh;
            overflow-x: hidden;
        }
        
        .particles {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            z-index: 1;
        }
        
        .particle {
            position: absolute;
            background: var(--primary);
            border-radius: 50%;
            animation: float 15s infinite;
            opacity: 0.3;
        }
        
        @keyframes float {
            0%, 100% { transform: translateY(0) rotate(0deg); }
            50% { transform: translateY(-100vh) rotate(360deg); }
        }
        
        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
            position: relative;
            z-index: 2;
        }
        
        .header {
            text-align: center;
            padding: 30px;
            background: rgba(108, 99, 255, 0.1);
            border-radius: 20px;
            margin-bottom: 30px;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(108, 99, 255, 0.2);
            animation: slideDown 0.5s ease;
        }
        
        @keyframes slideDown {
            from { transform: translateY(-50px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }
        
        .header h1 {
            font-size: 3em;
            background: linear-gradient(45deg, #6c63ff, #00ff88);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 10px;
        }
        
        .creator-badge {
            display: inline-block;
            padding: 5px 15px;
            background: rgba(255, 165, 2, 0.2);
            border-radius: 20px;
            font-size: 0.9em;
            color: var(--warning);
        }
        
        .command-bar {
            background: rgba(0, 0, 0, 0.3);
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-family: 'Courier New', monospace;
        }
        
        .command {
            color: var(--success);
            margin: 5px 0;
        }
        
        .mode-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 30px;
        }
        
        .mode-card {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 15px;
            padding: 20px;
            cursor: pointer;
            transition: all 0.3s ease;
            border: 2px solid transparent;
            text-align: center;
        }
        
        .mode-card:hover {
            transform: translateY(-5px);
            border-color: var(--primary);
            box-shadow: 0 10px 30px rgba(108, 99, 255, 0.3);
        }
        
        .mode-card.active {
            border-color: var(--primary);
            background: rgba(108, 99, 255, 0.2);
        }
        
        .mode-icon {
            font-size: 2em;
            margin-bottom: 10px;
        }
        
        .chat-container {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 20px;
            padding: 25px;
            backdrop-filter: blur(10px);
        }
        
        #chat-messages {
            height: 400px;
            overflow-y: auto;
            margin-bottom: 20px;
            padding: 20px;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 15px;
        }
        
        .message {
            margin-bottom: 15px;
            padding: 15px;
            border-radius: 10px;
            animation: messageSlide 0.3s ease;
        }
        
        @keyframes messageSlide {
            from { transform: translateX(-20px); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }
        
        .message.user {
            background: rgba(108, 99, 255, 0.3);
            margin-left: 50px;
        }
        
        .message.ai {
            background: rgba(0, 255, 136, 0.1);
            margin-right: 50px;
        }
        
        .input-container {
            display: flex;
            gap: 10px;
        }
        
        #user-input {
            flex: 1;
            padding: 15px;
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 25px;
            color: white;
            font-size: 16px;
        }
        
        .btn {
            padding: 12px 25px;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            font-size: 16px;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .btn-primary {
            background: var(--primary);
            color: white;
        }
        
        .btn-primary:hover {
            background: #5a52d5;
            transform: scale(1.05);
        }
        
        .btn-success {
            background: var(--success);
            color: var(--dark);
        }
        
        .btn-danger {
            background: var(--danger);
            color: white;
        }
        
        .footer {
            text-align: center;
            padding: 20px;
            margin-top: 30px;
            color: rgba(255, 255, 255, 0.5);
        }
    </style>
</head>
<body>
    <div class="particles" id="particles"></div>
    
    <div class="container">
        <div class="header">
            <h1>PSP</h1>
            <p style="font-size: 1.2em; margin: 10px 0;">Problem Solving Paradigm</p>
            <span class="creator-badge">Created by Frankline Rono</span>
            <div style="margin-top: 15px;">
                <span style="color: var(--success);">●</span> System Active
                <span style="margin-left: 15px; color: var(--warning);">⚡</span> tgpt Engine Ready
            </div>
        </div>
        
        <div class="command-bar">
            <div class="command">PSP> Available commands: /analyze /debug /design /optimize /innovate /learn /help /clear /save /export /settings</div>
            <div class="command">PSP> Interactive Mode v3.0 - Rono Edition</div>
        </div>
        
        <div class="mode-grid">
            <div class="mode-card active" onclick="setMode('analyze')">
                <div class="mode-icon">🔍</div>
                <h3>Analyze</h3>
                <small>Root Cause Analysis</small>
            </div>
            <div class="mode-card" onclick="setMode('debug')">
                <div class="mode-icon">🐛</div>
                <h3>Debug</h3>
                <small>Error Resolution</small>
            </div>
            <div class="mode-card" onclick="setMode('design')">
                <div class="mode-icon">🏗️</div>
                <h3>Design</h3>
                <small>Solution Architecture</small>
            </div>
            <div class="mode-card" onclick="setMode('optimize')">
                <div class="mode-icon">⚡</div>
                <h3>Optimize</h3>
                <small>Performance Tuning</small>
            </div>
            <div class="mode-card" onclick="setMode('innovate')">
                <div class="mode-icon">💡</div>
                <h3>Innovate</h3>
                <small>Creative Solutions</small>
            </div>
            <div class="mode-card" onclick="setMode('learn')">
                <div class="mode-icon">📚</div>
                <h3>Learn</h3>
                <small>Knowledge Acquisition</small>
            </div>
        </div>
        
        <div class="chat-container">
            <div id="chat-messages">
                <div class="message ai">
                    <strong>PSP AI:</strong> Welcome to Problem Solving Paradigm by Frankline Rono! 
                    I'm ready to help you solve problems. Select a mode and describe your problem.
                </div>
            </div>
            <div class="input-container">
                <input type="text" id="user-input" placeholder="Type /help for commands or describe your problem..." onkeypress="if(event.key==='Enter') sendMessage()">
                <button class="btn btn-primary" onclick="sendMessage()">Send</button>
                <button class="btn btn-success" onclick="quickSolve()">Quick Solve</button>
                <button class="btn btn-danger" onclick="clearChat()">Clear</button>
            </div>
        </div>
        
        <div class="footer">
            <p>© 2024 Frankline Rono | Problem Solving Paradigm v3.0.0 | Powered by tgpt</p>
        </div>
    </div>
    
    <script>
        // Create particles
        function createParticles() {
            const container = document.getElementById('particles');
            for (let i = 0; i < 50; i++) {
                const particle = document.createElement('div');
                particle.className = 'particle';
                particle.style.left = Math.random() * 100 + '%';
                particle.style.top = Math.random() * 100 + '%';
                particle.style.width = Math.random() * 5 + 'px';
                particle.style.height = particle.style.width;
                particle.style.animationDelay = Math.random() * 15 + 's';
                particle.style.animationDuration = (Math.random() * 10 + 10) + 's';
                container.appendChild(particle);
            }
        }
        
        createParticles();
        
        let currentMode = 'analyze';
        
        function setMode(mode) {
            currentMode = mode;
            document.querySelectorAll('.mode-card').forEach(card => card.classList.remove('active'));
            event.target.closest('.mode-card').classList.add('active');
        }
        
        async function sendMessage() {
            const input = document.getElementById('user-input');
            const message = input.value.trim();
            if (!message) return;
            
            // Handle commands
            if (message.startsWith('/')) {
                handleCommand(message);
                input.value = '';
                return;
            }
            
            addMessage('user', message);
            input.value = '';
            
            try {
                const response = await fetch('/api/solve', {
                    method: 'POST',
                    headers: {'Content-Type': 'application/json'},
                    body: JSON.stringify({
                        problem: message,
                        mode: currentMode
                    })
                });
                const data = await response.json();
                addMessage('ai', data.solution);
            } catch (error) {
                addMessage('ai', 'Error: Could not connect to PSP engine');
            }
        }
        
        function handleCommand(cmd) {
            switch(cmd) {
                case '/help':
                    addMessage('ai', `Available Commands:
                    /analyze - Switch to analysis mode
                    /debug - Switch to debug mode
                    /design - Switch to design mode
                    /optimize - Switch to optimization mode
                    /innovate - Switch to innovation mode
                    /learn - Switch to learning mode
                    /clear - Clear chat
                    /save - Save conversation
                    /export - Export solution
                    /settings - View settings
                    /help - Show this help`);
                    break;
                case '/clear':
                    clearChat();
                    break;
                case '/analyze': setModeDirect('analyze'); break;
                case '/debug': setModeDirect('debug'); break;
                case '/design': setModeDirect('design'); break;
                case '/optimize': setModeDirect('optimize'); break;
                case '/innovate': setModeDirect('innovate'); break;
                case '/learn': setModeDirect('learn'); break;
                default:
                    addMessage('ai', `Unknown command: ${cmd}. Type /help for available commands.`);
            }
        }
        
        function setModeDirect(mode) {
            currentMode = mode;
            document.querySelectorAll('.mode-card').forEach(card => {
                card.classList.remove('active');
                if (card.textContent.toLowerCase().includes(mode)) {
                    card.classList.add('active');
                }
            });
            addMessage('ai', `Switched to ${mode} mode.`);
        }
        
        function addMessage(type, content) {
            const messages = document.getElementById('chat-messages');
            const div = document.createElement('div');
            div.className = `message ${type}`;
            div.innerHTML = `<strong>${type === 'user' ? 'You' : 'PSP AI'}:</strong> ${content}`;
            messages.appendChild(div);
            messages.scrollTop = messages.scrollHeight;
        }
        
        function clearChat() {
            document.getElementById('chat-messages').innerHTML = '';
            addMessage('ai', 'Chat cleared. Ready for new problems.');
        }
        
        function quickSolve() {
            const input = document.getElementById('user-input');
            const message = input.value.trim();
            if (!message) {
                addMessage('ai', 'Please describe your problem first.');
                return;
            }
            sendMessage();
        }
    </script>
</body>
</html>
EOF
}

create_shortcuts() {
    # Create main executable
    cat > "$PREFIX/bin/psp" << 'EOF'
#!/bin/bash
bash $HOME/.psp/psp.sh "$@"
EOF
    chmod +x "$PREFIX/bin/psp"
    
    # Add aliases
    if ! grep -q "PSP Aliases by Frankline Rono" "$HOME/.bashrc" 2>/dev/null; then
        cat >> "$HOME/.bashrc" << 'EOF'

# ============================================
# PSP Aliases by Frankline Rono
# ============================================
alias psp='bash $HOME/.psp/psp.sh'
alias psp-i='psp --interactive'
alias psp-a='psp --analyze'
alias psp-d='psp --debug'
alias psp-ds='psp --design'
alias psp-o='psp --optimize'
alias psp-in='psp --innovate'
alias psp-l='psp --learn'
alias psp-web='psp --web'
alias psp-settings='psp --settings'
alias psp-update='psp --update'
alias psp-help='psp --help'
EOF
    fi
}

# ============================================
# ENHANCED INTERACTIVE MODE
# ============================================

interactive_mode() {
    clear
    display_mini_banner
    
    echo -e "${BOLD}${CYAN}Welcome to PSP Interactive Mode${NC}"
    echo -e "${YELLOW}Created by: Frankline Rono${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BOLD}Available Commands:${NC}"
    echo -e "  ${GREEN}/analyze${NC}  - Switch to Analysis Mode"
    echo -e "  ${GREEN}/debug${NC}    - Switch to Debug Mode"
    echo -e "  ${GREEN}/design${NC}   - Switch to Design Mode"
    echo -e "  ${GREEN}/optimize${NC} - Switch to Optimization Mode"
    echo -e "  ${GREEN}/innovate${NC} - Switch to Innovation Mode"
    echo -e "  ${GREEN}/learn${NC}    - Switch to Learning Mode"
    echo -e "  ${GREEN}/settings${NC} - View/Change Settings"
    echo -e "  ${GREEN}/history${NC}  - View Solution History"
    echo -e "  ${GREEN}/save${NC}     - Save Current Session"
    echo -e "  ${GREEN}/export${NC}   - Export Solution"
    echo -e "  ${GREEN}/clear${NC}    - Clear Screen"
    echo -e "  ${GREEN}/help${NC}     - Show This Menu"
    echo -e "  ${GREEN}/exit${NC}     - Return to Dashboard"
    echo -e "  ${GREEN}/quit${NC}     - Exit PSP"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"
    
    local current_mode="analyze"
    local session_active=true
    
    while [ "$session_active" = true ]; do
        # Show prompt with current mode
        echo -ne "${BOLD}${CYAN}[PSP:${YELLOW}${current_mode}${CYAN}]${NC}${BOLD}${WHITE}> ${NC}"
        read -r input
        
        # Handle empty input
        [ -z "$input" ] && continue
        
        # Process commands
        case "${input,,}" in
            "/exit"|"/quit")
                if [ "${input,,}" = "/quit" ]; then
                    echo -e "\n${GREEN}Thank you for using PSP by Frankline Rono!${NC}"
                    exit 0
                fi
                session_active=false
                ;;
            "/help")
                echo -e "\n${BOLD}${CYAN}PSP Interactive Mode Commands:${NC}"
                echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
                echo -e "  ${GREEN}/analyze, /a${NC}     Switch to Analysis Mode"
                echo -e "  ${GREEN}/debug, /d${NC}       Switch to Debug Mode"
                echo -e "  ${GREEN}/design, /ds${NC}     Switch to Design Mode"
                echo -e "  ${GREEN}/optimize, /o${NC}    Switch to Optimization Mode"
                echo -e "  ${GREEN}/innovate, /i${NC}    Switch to Innovation Mode"
                echo -e "  ${GREEN}/learn, /l${NC}       Switch to Learning Mode"
                echo -e "  ${GREEN}/settings${NC}        View/Change Settings"
                echo -e "  ${GREEN}/history${NC}         View Solution History"
                echo -e "  ${GREEN}/save${NC}            Save Current Session"
                echo -e "  ${GREEN}/export${NC}          Export Solution to File"
                echo -e "  ${GREEN}/clear, /c${NC}       Clear Screen"
                echo -e "  ${GREEN}/mode${NC}            Show Current Mode"
                echo -e "  ${GREEN}/quick${NC} <problem> Quick solve with current mode"
                echo -e "  ${GREEN}/exit${NC}            Return to Dashboard"
                echo -e "  ${GREEN}/quit${NC}            Exit PSP Completely"
                echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"
                ;;
            "/clear"|"/c")
                clear
                display_mini_banner
                echo -e "${BOLD}${CYAN}PSP Interactive Mode - ${current_mode^} Mode${NC}\n"
                ;;
            "/mode")
                echo -e "\n${YELLOW}Current Mode: ${BOLD}${current_mode^}${NC}"
                echo -e "${DIM}Description: ${PROBLEM_MODES[$current_mode]}${NC}\n"
                ;;
            "/analyze"|"/a")
                current_mode="analyze"
                echo -e "\n${GREEN}✓ Switched to ${BOLD}Analysis Mode${NC}"
                echo -e "${DIM}${PROBLEM_MODES[$current_mode]}${NC}\n"
                ;;
            "/debug"|"/d")
                current_mode="debug"
                echo -e "\n${GREEN}✓ Switched to ${BOLD}Debug Mode${NC}"
                echo -e "${DIM}${PROBLEM_MODES[$current_mode]}${NC}\n"
                ;;
            "/design"|"/ds")
                current_mode="design"
                echo -e "\n${GREEN}✓ Switched to ${BOLD}Design Mode${NC}"
                echo -e "${DIM}${PROBLEM_MODES[$current_mode]}${NC}\n"
                ;;
            "/optimize"|"/o")
                current_mode="optimize"
                echo -e "\n${GREEN}✓ Switched to ${BOLD}Optimization Mode${NC}"
                echo -e "${DIM}${PROBLEM_MODES[$current_mode]}${NC}\n"
                ;;
            "/innovate"|"/i")
                current_mode="innovate"
                echo -e "\n${GREEN}✓ Switched to ${BOLD}Innovation Mode${NC}"
                echo -e "${DIM}${PROBLEM_MODES[$current_mode]}${NC}\n"
                ;;
            "/learn"|"/l")
                current_mode="learn"
                echo -e "\n${GREEN}✓ Switched to ${BOLD}Learning Mode${NC}"
                echo -e "${DIM}${PROBLEM_MODES[$current_mode]}${NC}\n"
                ;;
            "/settings")
                show_settings_interactive
                ;;
            "/history")
                show_history_interactive
                ;;
            "/save")
                save_session
                ;;
            "/export")
                export_solution
                ;;
            "/quick "*|"/q "*)
                local problem="${input#/quick }"
                [ -z "$problem" ] && problem="${input#/q }"
                if [ -n "$problem" ]; then
                    echo -e "\n${YELLOW}Solving in ${current_mode^} mode...${NC}\n"
                    quick_solve_problem "$problem" "$current_mode"
                fi
                ;;
            *)
                # Treat as problem to solve
                echo -e "\n${CYAN}Analyzing problem in ${current_mode^} mode...${NC}"
                echo -e "${DIM}Thinking...${NC}\n"
                solve_problem_interactive "$input" "$current_mode"
                ;;
        esac
    done
}

solve_problem_interactive() {
    local problem="$1"
    local mode="$2"
    
    # Show thinking animation
    echo -ne "${YELLOW}🧠 Processing"
    for i in {1..5}; do
        echo -ne "."
        sleep 0.2
    done
    echo -e "${NC}\n"
    
    # Get system prompt
    local system_prompt=$(get_system_prompt "$mode")
    
    # Call tgpt
    local solution=$(tgpt --q "$problem" --preprompt "$system_prompt" 2>/dev/null)
    
    # Display solution with formatting
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BOLD}${GREEN}💡 Solution (${mode^} Mode):${NC}\n"
    echo -e "${WHITE}$solution${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"
    
    # Offer options
    echo -e "${BOLD}Options:${NC}"
    echo -e "  ${GREEN}[1]${NC} Refine Solution"
    echo -e "  ${GREEN}[2]${NC} Alternative Approach"
    echo -e "  ${GREEN}[3]${NC} Detailed Steps"
    echo -e "  ${GREEN}[4]${NC} Save Solution"
    echo -e "  ${GREEN}[5]${NC} Export to File"
    echo -e "  ${GREEN}[Enter]${NC} Continue"
    echo ""
    read -p "Select option: " option
    
    case $option in
        1)
            read -p "What aspects need refinement? " refinement
            echo -e "\n${YELLOW}Refining solution...${NC}\n"
            local refined=$(tgpt --q "Original: $solution\nRefine: $refinement" --preprompt "$system_prompt" 2>/dev/null)
            echo -e "${GREEN}Refined Solution:${NC}\n$refined\n"
            ;;
        2)
            echo -e "\n${YELLOW}Exploring alternatives...${NC}\n"
            local alternative=$(tgpt --q "Problem: $problem\nProvide 3 different approaches" --preprompt "$system_prompt" 2>/dev/null)
            echo -e "${GREEN}Alternative Approaches:${NC}\n$alternative\n"
            ;;
        3)
            echo -e "\n${YELLOW}Generating detailed steps...${NC}\n"
            local steps=$(tgpt --q "Based on: $solution\nProvide step-by-step implementation" --preprompt "$system_prompt" 2>/dev/null)
            echo -e "${GREEN}Implementation Steps:${NC}\n$steps\n"
            ;;
        4)
            save_solution_to_history "$problem" "$solution" "$mode"
            ;;
        5)
            export_solution_to_file "$problem" "$solution" "$mode"
            ;;
    esac
    
    read -p "Press Enter to continue..."
}

quick_solve_problem() {
    local problem="$1"
    local mode="$2"
    local system_prompt=$(get_system_prompt "$mode")
    local solution=$(tgpt --q "$problem" --preprompt "$system_prompt" 2>/dev/null)
    echo -e "${GREEN}Solution:${NC}\n$solution\n"
}

show_settings_interactive() {
    clear
    display_mini_banner
    echo -e "${BOLD}${CYAN}PSP Settings${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"
    
    local config=$(cat "$CONFIG_FILE")
    
    echo -e "${BOLD}Current Configuration:${NC}\n"
    echo -e "  ${CYAN}1.${NC} Provider: ${YELLOW}$(echo "$config" | jq -r '.provider')${NC}"
    echo -e "  ${CYAN}2.${NC} Model: ${YELLOW}$(echo "$config" | jq -r '.model')${NC}"
    echo -e "  ${CYAN}3.${NC} Temperature: ${YELLOW}$(echo "$config" | jq -r '.temperature')${NC}"
    echo -e "  ${CYAN}4.${NC} Max Tokens: ${YELLOW}$(echo "$config" | jq -r '.max_tokens')${NC}"
    echo -e "  ${CYAN}5.${NC} Theme: ${YELLOW}$(echo "$config" | jq -r '.theme')${NC}"
    echo -e "  ${CYAN}6.${NC} Web Search: ${YELLOW}$(echo "$config" | jq -r '.web_search')${NC}"
    echo -e "  ${CYAN}0.${NC} Back\n"
    
    read -p "Select setting to modify [0-6]: " choice
    
    case $choice in
        1) update_setting "provider" ;;
        2) update_setting "model" ;;
        3) update_setting "temperature" ;;
        4) update_setting "max_tokens" ;;
        5) update_setting "theme" ;;
        6) toggle_setting "web_search" ;;
        0) return ;;
    esac
    
    show_settings_interactive
}

update_setting() {
    local key=$1
    read -p "Enter new value for $key: " value
    jq ".$key = \"$value\"" "$CONFIG_FILE" > "${CONFIG_FILE}.tmp"
    mv "${CONFIG_FILE}.tmp" "$CONFIG_FILE"
    print_status "success" "$key updated to: $value"
}

toggle_setting() {
    local key=$1
    local current=$(jq -r ".$key" "$CONFIG_FILE")
    if [ "$current" = "true" ]; then
        jq ".$key = false" "$CONFIG_FILE" > "${CONFIG_FILE}.tmp"
        print_status "success" "$key disabled"
    else
        jq ".$key = true" "$CONFIG_FILE" > "${CONFIG_FILE}.tmp"
        print_status "success" "$key enabled"
    fi
    mv "${CONFIG_FILE}.tmp" "$CONFIG_FILE"
}

show_history_interactive() {
    clear
    display_mini_banner
    echo -e "${BOLD}${CYAN}Solution History${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"
    
    if [ ! -f "$SOLUTIONS_FILE" ] || [ "$(jq '. | length' "$SOLUTIONS_FILE")" = "0" ]; then
        print_status "warning" "No solutions in history"
        read -p "Press Enter to continue..."
        return
    fi
    
    echo -e "${BOLD}Recent Solutions:${NC}\n"
    jq -r '.[] | "\(.timestamp) [\(.mode)] \(.problem[0:50])..."' "$SOLUTIONS_FILE" | nl
    
    echo ""
    read -p "Enter number to view (0 to go back): " num
    
    if [ "$num" != "0" ] && [ -n "$num" ]; then
        local idx=$((num-1))
        clear
        display_mini_banner
        local solution=$(jq -r ".[$idx]" "$SOLUTIONS_FILE")
        echo -e "${BOLD}Problem:${NC}\n$(echo "$solution" | jq -r '.problem')\n"
        echo -e "${BOLD}Mode:${NC} $(echo "$solution" | jq -r '.mode')\n"
        echo -e "${BOLD}Solution:${NC}\n$(echo "$solution" | jq -r '.solution')\n"
        echo -e "${DIM}$(echo "$solution" | jq -r '.timestamp')${NC}\n"
        read -p "Press Enter to continue..."
    fi
}

save_session() {
    local timestamp=$(date +%Y%m%d_%H%M%S)
    local session_file="$PSP_HOME/sessions/session_$timestamp.json"
    
    print_status "info" "Saving session..."
    
    # Create session data
    jq -n \
        --arg timestamp "$(date -Iseconds)" \
        --arg mode "${current_mode:-analyze}" \
        --arg problems "$(jq -r '. | length' "$PROBLEMS_FILE")" \
        --arg solutions "$(jq -r '. | length' "$SOLUTIONS_FILE")" \
        '{
            timestamp: $timestamp,
            mode: $mode,
            problems_count: $problems,
            solutions_count: $solutions
        }' > "$session_file"
    
    print_status "success" "Session saved to: $session_file"
}

export_solution() {
    read -p "Enter solution number to export (from /history): " num
    
    if [ -n "$num" ]; then
        local idx=$((num-1))
        local solution=$(jq -r ".[$idx]" "$SOLUTIONS_FILE")
        local timestamp=$(date +%Y%m%d_%H%M%S)
        local export_file="$HOME/storage/downloads/psp_solution_$timestamp.md"
        
        cat > "$export_file" << EOF
# PSP Solution Report
**Generated by:** Frankline Rono's Problem Solving Paradigm
**Date:** $(date)
**Mode:** $(echo "$solution" | jq -r '.mode')

## Problem
$(echo "$solution" | jq -r '.problem')

## Solution
$(echo "$solution" | jq -r '.solution')

---
*Powered by tgpt Engine | PSP v${VERSION}*
EOF
        
        print_status "success" "Solution exported to: $export_file"
    fi
    read -p "Press Enter to continue..."
}

export_solution_to_file() {
    local problem="$1"
    local solution="$2"
    local mode="$3"
    local timestamp=$(date +%Y%m%d_%H%M%S)
    local export_file="$HOME/storage/downloads/psp_solution_$timestamp.md"
    
    cat > "$export_file" << EOF
# PSP Solution Report
**Generated by:** Frankline Rono's Problem Solving Paradigm
**Date:** $(date)
**Mode:** $mode

## Problem
$problem

## Solution
$solution

---
*Powered by tgpt Engine | PSP v${VERSION}*
EOF
    
    print_status "success" "Solution exported to: $export_file"
}

save_solution_to_history() {
    local problem="$1"
    local solution="$2"
    local mode="$3"
    local timestamp=$(date -Iseconds)
    
    local entry=$(jq -n \
        --arg timestamp "$timestamp" \
        --arg problem "$problem" \
        --arg solution "$solution" \
        --arg mode "$mode" \
        '{timestamp: $timestamp, problem: $problem, solution: $solution, mode: $mode}')
    
    if [ ! -f "$SOLUTIONS_FILE" ]; then
        echo "[]" > "$SOLUTIONS_FILE"
    fi
    
    local temp_file=$(mktemp)
    jq ". + [$entry]" "$SOLUTIONS_FILE" > "$temp_file"
    mv "$temp_file" "$SOLUTIONS_FILE"
    
    print_status "success" "Solution saved to history"
}

# ============================================
# PROBLEM SOLVING ENGINE
# ============================================

get_system_prompt() {
    local mode=$1
    case $mode in
        "analyze")
            echo "You are an expert problem analyzer in Frankline Rono's Problem Solving Paradigm. Use systematic approaches including:
- Root Cause Analysis (5 Whys, Fishbone Diagram)
- SWOT Analysis
- Impact Assessment
- Constraint Identification
Provide structured, thorough analysis with actionable insights."
            ;;
        "debug")
            echo "You are a senior debugging specialist in Frankline Rono's PSP. Follow systematic approach:
- Reproduce the issue systematically
- Isolate variables methodically
- Form and test hypotheses
- Document root cause clearly
- Provide step-by-step resolution"
            ;;
        "design")
            echo "You are a solution architect in Frankline Rono's PSP. Focus on:
- System Design Patterns & Architecture
- Trade-off Analysis & Decision Making
- Scalability & Performance Considerations
- Implementation Strategy & Roadmap
Create comprehensive, scalable solutions with clear rationale."
            ;;
        "optimize")
            echo "You are a performance optimization expert in Frankline Rono's PSP. Consider:
- Bottleneck Identification & Profiling
- Resource Utilization & Efficiency
- Algorithm Optimization & Complexity
- Caching & Load Balancing Strategies
Provide measurable optimization strategies with benchmarks."
            ;;
        "innovate")
            echo "You are a creative innovation consultant in Frankline Rono's PSP. Encourage:
- Design Thinking & Lateral Thinking
- Brainstorming & Ideation Techniques
- Rapid Prototyping & MVP Approach
- Out-of-the-box & Disruptive Solutions
Foster innovative, breakthrough solutions."
            ;;
        "learn")
            echo "You are a knowledge acquisition specialist in Frankline Rano's PSP. Structure with:
- Concept Breakdown & Simplification
- Practical Examples & Analogies
- Progressive Complexity Building
- Knowledge Checks & Exercises
- Real-world Applications"
            ;;
        *)
            echo "You are an expert problem solver in Frankline Rono's Problem Solving Paradigm. Provide comprehensive, practical, and innovative solutions."
            ;;
    esac
}

# ============================================
# DASHBOARD
# ============================================

show_dashboard() {
    while true; do
        clear
        display_banner
        
        # System Status
        echo -e "${BOLD}${CYAN}📊 System Status${NC}"
        echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
        
        if command -v tgpt &> /dev/null; then
            echo -e "  ${GREEN}●${NC} tgpt Engine: ${GREEN}Online${NC} ${DIM}(v$(tgpt --version 2>&1 | head -1))${NC}"
        else
            echo -e "  ${RED}●${NC} tgpt Engine: ${RED}Offline${NC}"
        fi
        
        if [ -f "$CONFIG_FILE" ]; then
            local provider=$(jq -r '.provider' "$CONFIG_FILE")
            local model=$(jq -r '.model' "$CONFIG_FILE")
            local temp=$(jq -r '.temperature' "$CONFIG_FILE")
            echo -e "  ${GREEN}●${NC} Provider: ${YELLOW}$provider${NC} | Model: ${YELLOW}$model${NC} | Temp: ${YELLOW}$temp${NC}"
        fi
        
        local problem_count=$(jq '. | length' "$PROBLEMS_FILE" 2>/dev/null || echo "0")
        local solution_count=$(jq '. | length' "$SOLUTIONS_FILE" 2>/dev/null || echo "0")
        echo -e "  ${GREEN}●${NC} Session: ${YELLOW}$problem_count${NC} problems | ${YELLOW}$solution_count${NC} solutions"
        
        # Main Menu
        echo -e "\n${BOLD}${CYAN}🎯 Main Menu${NC}"
        echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
        echo -e "  ${GREEN}[I]${NC} ${BOLD}Interactive Mode${NC} ${YELLOW}★${NC} - Advanced problem solving session"
        echo -e "  ${GREEN}[A]${NC} Analyze Problem - Root cause analysis"
        echo -e "  ${GREEN}[D]${NC} Debug Issue - Systematic debugging"
        echo -e "  ${GREEN}[DS]${NC} Design Solution - Architecture design"
        echo -e "  ${GREEN}[O]${NC} Optimize System - Performance tuning"
        echo -e "  ${GREEN}[IN]${NC} Innovate - Creative solutions"
        echo -e "  ${GREEN}[L]${NC} Learn - Knowledge acquisition"
        
        echo -e "\n${BOLD}${CYAN}⚙️  System${NC}"
        echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
        echo -e "  ${GREEN}[S]${NC} Settings & Configuration"
        echo -e "  ${GREEN}[H]${NC} Solution History"
        echo -e "  ${GREEN}[W]${NC} Web Dashboard"
        echo -e "  ${GREEN}[E]${NC} Export Solutions"
        echo -e "  ${GREEN}[U]${NC} Update PSP"
        echo -e "  ${GREEN}[X]${NC} Exit PSP"
        
        echo -e "\n${BOLD}${CYAN}💡 Quick Commands${NC}"
        echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
        echo -e "  ${DIM}psp --interactive    psp --analyze \"problem\"${NC}"
        echo -e "  ${DIM}psp --debug \"error\"  psp --web 8080${NC}"
        
        echo -e "\n${YELLOW}${BOLD}PSP>${NC} "
        read -r choice
        
        case "${choice^^}" in
            "I") interactive_mode ;;
            "A") quick_solve_menu "analyze" ;;
            "D") quick_solve_menu "debug" ;;
            "DS") quick_solve_menu "design" ;;
            "O") quick_solve_menu "optimize" ;;
            "IN") quick_solve_menu "innovate" ;;
            "L") quick_solve_menu "learn" ;;
            "S") show_settings_interactive ;;
            "H") show_history_interactive ;;
            "W") start_web_server ;;
            "E") export_solutions_menu ;;
            "U") update_psp ;;
            "X") 
                clear
                echo -e "\n${GREEN}${BOLD}"
                cowsay -f tux "Thank you for using PSP! - Frankline Rono"
                echo -e "${NC}\n"
                exit 0
                ;;
            *) 
                print_status "error" "Invalid option. Please try again."
                sleep 1
                ;;
        esac
    done
}

quick_solve_menu() {
    local mode=$1
    clear
    display_mini_banner
    echo -e "${BOLD}${CYAN}Quick Solve - ${mode^} Mode${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"
    echo -e "${YELLOW}Describe your problem (type 'done' on a new line to finish):${NC}"
    
    local problem=""
    while IFS= read -r line; do
        [ "$line" = "done" ] && break
        problem+="$line\n"
    done
    
    if [ -n "$problem" ]; then
        solve_problem_interactive "$problem" "$mode"
    fi
}

export_solutions_menu() {
    clear
    display_mini_banner
    echo -e "${BOLD}${CYAN}Export Solutions${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"
    
    echo -e "Export Format:"
    echo -e "  ${GREEN}[1]${NC} Markdown"
    echo -e "  ${GREEN}[2]${NC} JSON"
    echo -e "  ${GREEN}[3]${NC} HTML"
    echo -e "  ${GREEN}[0]${NC} Back\n"
    
    read -p "Select format [0-3]: " format
    
    if [ "$format" = "0" ]; then
        return
    fi
    
    local timestamp=$(date +%Y%m%d_%H%M%S)
    local export_file="$HOME/storage/downloads/psp_solutions_$timestamp"
    
    case $format in
        1)
            export_file="$export_file.md"
            echo "# PSP Solutions Report" > "$export_file"
            echo "**Generated by:** Frankline Rono's Problem Solving Paradigm" >> "$export_file"
            echo "**Date:** $(date)" >> "$export_file"
            echo "" >> "$export_file"
            jq -r '.[] | "## Problem\n\(.problem)\n\n### Solution\n\(.solution)\n\n---\n"' "$SOLUTIONS_FILE" >> "$export_file"
            ;;
        2)
            export_file="$export_file.json"
            cp "$SOLUTIONS_FILE" "$export_file"
            ;;
        3)
            export_file="$export_file.html"
            cat > "$export_file" << EOF
<!DOCTYPE html>
<html>
<head>
    <title>PSP Solutions by Frankline Rono</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 800px; margin: 0 auto; padding: 20px; }
        h1 { color: #6c63ff; }
        .solution { margin: 20px 0; padding: 20px; background: #f5f5f5; border-radius: 10px; }
    </style>
</head>
<body>
    <h1>PSP Solutions Report</h1>
    <p>Generated by Frankline Rono's Problem Solving Paradigm</p>
    <p>Date: $(date)</p>
EOF
            jq -r '.[] | "<div class=\"solution\"><h2>Problem</h2><p>\(.problem)</p><h3>Solution</h3><p>\(.solution)</p><p><em>Mode: \(.mode) | \(.timestamp)</em></p></div>"' "$SOLUTIONS_FILE" >> "$export_file"
            echo "</body></html>" >> "$export_file"
            ;;
    esac
    
    print_status "success" "Solutions exported to: $export_file"
    read -p "Press Enter to continue..."
}

start_web_server() {
    local port=${1:-8080}
    clear
    display_mini_banner
    print_status "info" "Starting PSP Web Dashboard..."
    print_status "info" "Access at: http://localhost:$port"
    print_status "warning" "Press Ctrl+C to stop the server"
    
    cd "$PSP_HOME/web"
    
    # Create server script
    cat > server.py << EOF
import http.server
import json
import subprocess
import sys
from urllib.parse import urlparse

class PSPHandler(http.server.SimpleHTTPRequestHandler):
    def do_POST(self):
        if self.path == '/api/solve':
            content_length = int(self.headers['Content-Length'])
            post_data = self.rfile.read(content_length)
            data = json.loads(post_data)
            
            problem = data.get('problem', '')
            mode = data.get('mode', 'analyze')
            
            result = subprocess.run(
                ['bash', '../psp.sh', '--api-solve', problem, mode],
                capture_output=True,
                text=True
            )
            
            response = {'solution': result.stdout}
            
            self.send_response(200)
            self.send_header('Content-type', 'application/json')
            self.send_header('Access-Control-Allow-Origin', '*')
            self.end_headers()
            self.wfile.write(json.dumps(response).encode())
    
    def do_OPTIONS(self):
        self.send_response(200)
        self.send_header('Access-Control-Allow-Origin', '*')
        self.send_header('Access-Control-Allow-Methods', 'GET, POST, OPTIONS')
        self.send_header('Access-Control-Allow-Headers', 'Content-Type')
        self.end_headers()

if __name__ == '__main__':
    server = http.server.HTTPServer(('0.0.0.0', $port), PSPHandler)
    print(f'PSP Web Dashboard running on port $port')
    print('Created by Frankline Rono')
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print('\nShutting down...')
        server.shutdown()
EOF
    
    python server.py
}

update_psp() {
    clear
    display_mini_banner
    print_status "info" "Checking for updates..."
    
    # Update tgpt
    print_status "info" "Updating tgpt engine..."
    go install github.com/aandrew-me/tgpt/v2@latest 2>/dev/null
    cp "$HOME/go/bin/tgpt" "$TGPT_PATH" 2>/dev/null
    
    print_status "success" "PSP updated to version $VERSION"
    print_status "info" "Created by Frankline Rono"
    read -p "Press Enter to continue..."
}

# ============================================
# API MODE
# ============================================

api_solve() {
    local problem="$1"
    local mode="$2"
    local system_prompt=$(get_system_prompt "$mode")
    local solution=$(tgpt --q "$problem" --preprompt "$system_prompt" 2>/dev/null)
    echo "$solution"
}

# ============================================
# MAIN FUNCTION
# ============================================

main() {
    # Check if first run
    if [ ! -d "$PSP_HOME" ]; then
        print_status "info" "First time setup required..."
        install_psp
    fi
    
    # Parse arguments
    case "$1" in
        "--install"|"-i")
            install_psp
            ;;
        "--interactive"|"-I")
            interactive_mode
            ;;
        "--analyze"|"-a")
            shift
            [ -n "$1" ] && solve_problem_interactive "$*" "analyze" || quick_solve_menu "analyze"
            ;;
        "--debug"|"-d")
            shift
            [ -n "$1" ] && solve_problem_interactive "$*" "debug" || quick_solve_menu "debug"
            ;;
        "--design"|"-ds")
            shift
            [ -n "$1" ] && solve_problem_interactive "$*" "design" || quick_solve_menu "design"
            ;;
        "--optimize"|"-o")
            shift
            [ -n "$1" ] && solve_problem_interactive "$*" "optimize" || quick_solve_menu "optimize"
            ;;
        "--innovate"|"-in")
            shift
            [ -n "$1" ] && solve_problem_interactive "$*" "innovate" || quick_solve_menu "innovate"
            ;;
        "--learn"|"-l")
            shift
            [ -n "$1" ] && solve_problem_interactive "$*" "learn" || quick_solve_menu "learn"
            ;;
        "--web"|"-w")
            start_web_server "${2:-8080}"
            ;;
        "--settings"|"-s")
            show_settings_interactive
            ;;
        "--api-solve")
            api_solve "$2" "$3"
            ;;
        "--help"|"-h")
            display_banner
            echo -e "\n${BOLD}PSP - Problem Solving Paradigm${NC}"
            echo -e "${YELLOW}Created by: Frankline Rono${NC}\n"
            echo -e "Usage: psp [OPTIONS] [PROBLEM]\n"
            echo -e "${BOLD}Options:${NC}"
            echo -e "  -I, --interactive    Start Interactive Mode ${YELLOW}★${NC}"
            echo -e "  -a, --analyze        Quick Analysis Mode"
            echo -e "  -d, --debug          Debug Mode"
            echo -e "  -ds, --design        Design Mode"
            echo -e "  -o, --optimize       Optimization Mode"
            echo -e "  -in, --innovate      Innovation Mode"
            echo -e "  -l, --learn          Learning Mode"
            echo -e "  -w, --web [PORT]     Start Web Dashboard"
            echo -e "  -s, --settings       Open Settings"
            echo -e "  -h, --help           Show This Help"
            echo -e "\n${BOLD}Examples:${NC}"
            echo -e "  psp -I                    # Interactive mode"
            echo -e "  psp -a \"Server is slow\"   # Analyze problem"
            echo -e "  psp -w 8080               # Web dashboard on port 8080"
            ;;
        *)
            check_dependencies
            show_dashboard
            ;;
    esac
}

# Save script to PSP home
if [ ! -f "$PSP_HOME/psp.sh" ]; then
    mkdir -p "$PSP_HOME"
    cp "$0" "$PSP_HOME/psp.sh" 2>/dev/null
    chmod +x "$PSP_HOME/psp.sh" 2>/dev/null
fi

# Start PSP
main "$@"
