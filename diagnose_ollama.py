#!/usr/bin/env python3
"""
OLLAMA DIAGNOSTIC TOOL
Checks why Ollama isn't loading or responding
"""

import os
import sys
import socket
import subprocess
import json
import requests
import time
from pathlib import Path
from datetime import datetime

# Colors for terminal output
GREEN = '\033[92m'
RED = '\033[91m'
YELLOW = '\033[93m'
CYAN = '\033[96m'
MAGENTA = '\033[95m'
RESET = '\033[0m'
BOLD = '\033[1m'

def print_header(text):
    print(f"\n{BOLD}{CYAN}{'='*60}{RESET}")
    print(f"{BOLD}{CYAN}{text:^60}{RESET}")
    print(f"{BOLD}{CYAN}{'='*60}{RESET}\n")

def print_pass(text):
    print(f"{GREEN}✓{RESET} {text}")

def print_fail(text):
    print(f"{RED}✗{RESET} {text}")

def print_warning(text):
    print(f"{YELLOW}⚠{RESET} {text}")

def print_info(text):
    print(f"{CYAN}ℹ{RESET} {text}")

def check_process_running():
    """Check if Ollama process is running"""
    print_header("1. PROCESS CHECK")
    
    try:
        # Windows process check
        result = subprocess.run(
            ['tasklist', '/FI', 'IMAGENAME eq ollama.exe'],
            capture_output=True,
            text=True
        )
        
        if 'ollama.exe' in result.stdout:
            print_pass("Ollama process is RUNNING")
            return True
        else:
            print_fail("Ollama process is NOT running")
            print_warning("  → Start Ollama: ollama serve (in PowerShell or CMD)")
            return False
    except Exception as e:
        print_fail(f"Could not check process: {e}")
        return False

def check_port_availability():
    """Check if port 11434 is open and listening"""
    print_header("2. PORT CHECK (localhost:11434)")
    
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(2)
        result = sock.connect_ex(('localhost', 11434))
        sock.close()
        
        if result == 0:
            print_pass("Port 11434 is OPEN and LISTENING")
            return True
        else:
            print_fail("Port 11434 is CLOSED or NOT RESPONDING")
            print_warning("  → Ollama may not have started yet")
            print_warning("  → Wait 30 seconds after starting Ollama")
            return False
    except Exception as e:
        print_fail(f"Port check failed: {e}")
        return False

def check_api_connectivity():
    """Check if Ollama API is responding"""
    print_header("3. API CONNECTIVITY")
    
    try:
        response = requests.get('http://localhost:11434/api/tags', timeout=5)
        if response.status_code == 200:
            print_pass("API is RESPONDING ✓")
            return True
        else:
            print_fail(f"API returned status {response.status_code}")
            return False
    except requests.exceptions.ConnectionError:
        print_fail("Cannot connect to API - connection refused")
        print_warning("  → Is the port really listening? Check firewall")
        return False
    except requests.exceptions.Timeout:
        print_fail("API request TIMEOUT (5 seconds)")
        print_warning("  → Ollama may be overloaded or stuck loading")
        return False
    except Exception as e:
        print_fail(f"API connectivity error: {e}")
        return False

def check_models_installed():
    """Check which models are installed"""
    print_header("4. INSTALLED MODELS")
    
    try:
        response = requests.get('http://localhost:11434/api/tags', timeout=5)
        data = response.json()
        
        models = data.get('models', [])
        if not models:
            print_warning("NO MODELS INSTALLED")
            print_info("  → Download a model: ollama pull mistral")
            print_info("  → Or: ollama pull llama2")
            return False
        
        print_pass(f"Found {len(models)} model(s):")
        for model in models:
            name = model.get('name', 'Unknown')
            size = model.get('size', 0)
            size_gb = size / (1024**3)
            print(f"     • {name} ({size_gb:.1f} GB)")
        
        return True
    except Exception as e:
        print_fail(f"Could not retrieve model list: {e}")
        return False

def check_ollama_installation():
    """Check if Ollama is installed"""
    print_header("5. INSTALLATION CHECK")
    
    try:
        result = subprocess.run(
            ['ollama', '--version'],
            capture_output=True,
            text=True,
            timeout=5
        )
        
        if result.returncode == 0:
            print_pass(f"Ollama is installed: {result.stdout.strip()}")
            return True
        else:
            print_fail("Ollama command failed")
            return False
    except FileNotFoundError:
        print_fail("Ollama is NOT installed or not in PATH")
        print_warning("  → Download from: https://ollama.ai")
        return False
    except Exception as e:
        print_fail(f"Installation check error: {e}")
        return False

def check_disk_space():
    """Check available disk space"""
    print_header("6. DISK SPACE")
    
    try:
        # Check C: drive (Windows)
        result = subprocess.run(
            ['powershell', '-Command', 
             'Get-Volume -DriveLetter C | Select-Object SizeRemaining, Size'],
            capture_output=True,
            text=True
        )
        
        # Try simpler method
        import shutil
        stat = shutil.disk_usage('C:/')
        free_gb = stat.free / (1024**3)
        total_gb = stat.total / (1024**3)
        used_gb = stat.used / (1024**3)
        
        if free_gb < 5:
            print_fail(f"LOW DISK SPACE: {free_gb:.1f} GB free")
            print_warning("  → Models need at least 4-8 GB to load")
        else:
            print_pass(f"Disk space: {free_gb:.1f} GB free / {total_gb:.1f} GB total")
            return True
    except Exception as e:
        print_warning(f"Could not check disk space: {e}")
        return False

def test_model_generation():
    """Try generating a simple response"""
    print_header("7. MODEL TEST (QUICK GENERATION)")
    
    try:
        print_info("Sending test prompt to Ollama...")
        response = requests.post(
            'http://localhost:11434/api/generate',
            json={
                'model': 'mistral',
                'prompt': 'Say hello',
                'stream': False
            },
            timeout=30
        )
        
        if response.status_code == 200:
            data = response.json()
            result = data.get('response', '').strip()[:100]
            print_pass(f"Model responded: {result}...")
            return True
        else:
            print_fail(f"Generation failed with status {response.status_code}")
            return False
    except requests.exceptions.Timeout:
        print_fail("Model generation TIMEOUT")
        print_warning("  → Model may be loading for the first time (5-15 min)")
        print_warning("  → Or system resources are insufficient")
        return False
    except requests.exceptions.ConnectionError:
        print_fail("Cannot connect to model API")
        return False
    except Exception as e:
        print_fail(f"Model test error: {e}")
        return False

def check_system_resources():
    """Check CPU, RAM, GPU"""
    print_header("8. SYSTEM RESOURCES")
    
    try:
        import psutil
        
        # CPU
        cpu_percent = psutil.cpu_percent(interval=1)
        cpu_cores = psutil.cpu_count()
        print(f"   CPU: {cpu_percent}% (cores: {cpu_cores})")
        
        # RAM
        ram = psutil.virtual_memory()
        ram_free_gb = ram.available / (1024**3)
        ram_total_gb = ram.total / (1024**3)
        print(f"   RAM: {ram_free_gb:.1f} GB free / {ram_total_gb:.1f} GB total ({ram.percent}%)")
        
        if ram_free_gb < 2:
            print_warning("  → LOW RAM - Close other apps to free memory")
        else:
            print_pass("Sufficient RAM available")
        
        # GPU (NVIDIA)
        try:
            gpu_check = subprocess.run(
                ['nvidia-smi', '--query-gpu=name,memory.free,memory.total', '--format=csv,noheader'],
                capture_output=True,
                text=True,
                timeout=5
            )
            if gpu_check.returncode == 0:
                print(f"   GPU: {gpu_check.stdout.strip()}")
        except:
            print(f"   GPU: None (CPU only)")
        
        return True
    except ImportError:
        print_warning("psutil not installed - skipping detailed resource check")
        print_info("  → Install: pip install psutil")
        return False
    except Exception as e:
        print_warning(f"Resource check error: {e}")
        return False

def generate_report():
    """Generate final diagnostic report"""
    print_header("DIAGNOSTIC SUMMARY")
    
    checks = {
        'Installation': check_ollama_installation(),
        'Process Running': check_process_running(),
        'Port Available': check_port_availability(),
        'API Connected': check_api_connectivity(),
        'Models Installed': check_models_installed(),
        'Disk Space': check_disk_space(),
    }
    
    check_system_resources()
    
    print_header("RECOMMENDATIONS")
    
    passed = sum(1 for v in checks.values() if v)
    total = len(checks)
    
    print(f"\n{BOLD}Status: {passed}/{total} checks passed{RESET}\n")
    
    if not checks['Installation']:
        print(f"{BOLD}{MAGENTA}ACTION 1: INSTALL OLLAMA{RESET}")
        print("  → Download: https://ollama.ai/download")
        print("  → Install and restart PowerShell\n")
    
    if checks['Installation'] and not checks['Process Running']:
        print(f"{BOLD}{MAGENTA}ACTION 2: START OLLAMA{RESET}")
        print("  → Run: ollama serve")
        print("  → Wait 30 seconds for startup\n")
    
    if checks['Process Running'] and not checks['Models Installed']:
        print(f"{BOLD}{MAGENTA}ACTION 3: PULL A MODEL{RESET}")
        print("  → Run: ollama pull mistral")
        print("  → Wait for download (first time: 5-15 min)\n")
    
    if checks['API Connected'] and not checks.get('API Connected'):
        print(f"{BOLD}{MAGENTA}ACTION 4: CHECK FIREWALL{RESET}")
        print("  → Port 11434 may be blocked")
        print("  → Allow Ollama in Windows Firewall\n")
    
    if all(checks.values()):
        print(f"{BOLD}{GREEN}✅ EVERYTHING LOOKS GOOD!{RESET}")
        print("  → Ollama should be working")
        print("  → Open miss-vale-chat.html or the-britt-chat.html\n")
    else:
        print(f"{BOLD}{YELLOW}⚠ SOME ISSUES DETECTED{RESET}")
        print("  → Follow the ACTION steps above\n")

if __name__ == '__main__':
    try:
        print(f"\n{BOLD}{MAGENTA}OLLAMA DIAGNOSTIC TOOL{RESET}")
        print(f"Started: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        
        generate_report()
        
        print(f"\n{BOLD}{CYAN}Need help?{RESET}")
        print("  • Ollama forum: https://github.com/ollama/ollama/issues")
        print("  • Check system logs for errors")
        print(f"  • Run this script again after making changes\n")
        
    except KeyboardInterrupt:
        print(f"\n{YELLOW}Diagnostic cancelled{RESET}\n")
        sys.exit(0)
    except Exception as e:
        print(f"\n{RED}Fatal error: {e}{RESET}\n")
        sys.exit(1)
