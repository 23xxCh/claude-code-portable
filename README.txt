Claude Code Portable - Factory Debug Tool (DeepSeek)
====================================================

A portable Claude Code setup for factory PLC/CNC debugging.
No installation needed - just plug in USB and run.

Requirements:
  1. Factory PC needs internet (WiFi or wired)
  2. Windows 10/11 x64
  3. No software installation needed

Quick Start:
  1. Download claude.exe from:
     https://github.com/nancheung/cc-releases
     (Get the latest windows-x64 version)
  2. Place claude.exe in this folder AND in .local/bin/
  3. Copy your skills from ~/.claude/skills/ to .claude/skills/
  4. Double-click "启动ClaudeCode.bat"
  5. Start chatting!

Directory Structure:
  F:\claude\
    claude.exe                 <- Place here (from GitHub release)
    启动ClaudeCode.bat         <- Double-click to launch
    README.txt                 <- This file
    .local/bin/claude.exe      <- Also place here
    .claude/
      settings.json            <- DeepSeek API config
      CLAUDE.md                <- Your instructions
      skills/                  <- Copy from ~/.claude/skills/

API Configuration:
  Edit "启动ClaudeCode.bat" or ".claude/settings.json":
  - ANTHROPIC_AUTH_TOKEN: Your DeepSeek API key
  - ANTHROPIC_BASE_URL: https://api.deepseek.com/anthropic
  - ANTHROPIC_MODEL: deepseek-v4-pro or deepseek-v4-flash

Example Prompts for PLC/CNC:
  - "Help me analyze this Mitsubishi FX5U ladder diagram"
  - "Generate a Siemens S7-1200 PID temperature control FB"
  - "This G-code has an error at line 150, check it"
  - "Optimize this Omron NJ structured text code"
  - "Write a Modbus TCP communication program"

FAQ:
  Q: Double-click bat does nothing
  A: Right-click -> Run as administrator, or check antivirus

  Q: Network error
  A: Make sure factory WiFi has internet access

  Q: USB drive letter changed
  A: Right-click bat -> Edit, change the drive letter in the path

  Q: "claude command is missing" error
  A: Make sure claude.exe is in BOTH locations:
     - F:\claude\claude.exe
     - F:\claude\.local\bin\claude.exe

  Q: No skills available
  A: Copy skills from your local installation:
     xcopy "%USERPROFILE%\.claude\skills" "F:\claude\.claude\skills\" /E /I
