Claude Code 便携版 - 工厂 PLC/CNC 调试工具 (DeepSeek)
=====================================================

一个便携版的 Claude Code，用于工厂调试 PLC、编写 CNC 程序。
无需安装任何软件 - 插入 U盘即可使用。

使用前提:
  1. 工厂电脑需要有网络（WiFi 或有线）
  2. Windows 10/11 x64 系统
  3. 不需要安装任何软件

快速开始:
  1. 从以下地址下载 claude.exe:
     https://github.com/nancheung/cc-releases
     (下载最新 windows-x64 版本)
  2. 将 claude.exe 放到本文件夹 AND .local/bin/ 文件夹
  3. 从你本机复制 skills 到 .claude/skills/
  4. 双击 "启动ClaudeCode.bat"
  5. 开始对话！

目录结构:
  U盘:\claude\
    claude.exe                 <- 放在这里（从 GitHub Release 下载）
    启动ClaudeCode.bat         <- 双击启动
    README.txt                 <- 本文件
    .local/bin/claude.exe      <- 也放在这里
    .claude/
      settings.json            <- DeepSeek API 配置
      CLAUDE.md                <- 你的个人指令
      skills/                  <- 从 ~/.claude/skills/ 复制

API 配置:
  编辑 "启动ClaudeCode.bat" 或 ".claude/settings.json":
  - ANTHROPIC_AUTH_TOKEN: 你的 DeepSeek API Key
  - ANTHROPIC_BASE_URL: https://api.deepseek.com/anthropic
  - ANTHROPIC_MODEL: deepseek-v4-pro 或 deepseek-v4-flash

常用 PLC/CNC 提示词:
  - "帮我分析这段三菱 FX5U 的梯形图程序"
  - "生成西门子 S7-1200 的 PID 温控功能块"
  - "这段 G 代码在第150行报错了，帮我检查"
  - "优化这段欧姆龙 NJ 的 ST 结构化文本"
  - "帮我写一个 Modbus TCP 通讯程序"
  - "这段西门子 S7-1500 的 FC 功能块有什么问题？"

常见问题:
  Q: 双击 bat 没反应
  A: 右键 → 以管理员身份运行，或检查杀毒软件

  Q: 提示网络错误
  A: 确认工厂 WiFi 可以上网

  Q: U盘盘符变了
  A: 右键 bat → 编辑，修改路径中的盘符

  Q: 提示 "claude command is missing" 错误
  A: 确保 claude.exe 放在两个位置:
     - U盘:\claude\claude.exe
     - U盘:\claude\.local\bin\claude.exe

  Q: 没有 skills 可用
  A: 从你本机复制 skills:
     xcopy "%USERPROFILE%\.claude\skills" "U盘:\claude\.claude\skills\" /E /I
