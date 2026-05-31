@echo off
chcp 65001 >nul
title Claude Code - Portable (DeepSeek)

set USB_ROOT=%~dp0

REM --- DeepSeek API ---
set ANTHROPIC_AUTH_TOKEN=sk-1513185624b947319424ac2d65ae76c8
set ANTHROPIC_BASE_URL=https://api.deepseek.com/anthropic

REM --- Models ---
set ANTHROPIC_MODEL=deepseek-v4-pro
set ANTHROPIC_DEFAULT_HAIKU_MODEL=deepseek-v4-flash
set ANTHROPIC_DEFAULT_HAIKU_MODEL_NAME=deepseek-v4-flash
set ANTHROPIC_DEFAULT_OPUS_MODEL=deepseek-v4-pro[1M]
set ANTHROPIC_DEFAULT_OPUS_MODEL_NAME=deepseek-v4-pro
set ANTHROPIC_DEFAULT_SONNET_MODEL=deepseek-v4-pro[1M]
set ANTHROPIC_DEFAULT_SONNET_MODEL_NAME=deepseek-v4-pro

REM --- Optimizations ---
set API_TIMEOUT_MS=600000
set CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1
set CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1
set CLAUDE_CODE_EFFORT_LEVEL=max
set ENABLE_TOOL_SEARCH=true

REM --- Redirect config to USB ---
set HOME=%USB_ROOT%
set USERPROFILE=%USB_ROOT%

REM --- Launch ---
echo.
echo ========================================
echo   Claude Code Portable (DeepSeek API)
echo ========================================
echo.

"%USB_ROOT%.local\bin\claude.exe" %*

if %ERRORLEVEL% neq 0 (
    echo.
    echo [ERROR] Claude Code exited with code: %ERRORLEVEL%
    pause
)
