# auto-memory-sync - README

## 功能说明

自动记忆同步技能，持续记录所有活动到记忆。

## 快速开始

### 安装

技能已自动安装到羊羊技能库
位置：`C:\Users\Administrator\.openclaw\workspace\skills\auto-memory-sync`

### 使用

```powershell
# 同步记忆
.\scripts\main.ps1 -Action "sync" -Content "xxx"

# 回顾记忆
.\scripts\main.ps1 -Action "review" -Date "2026-03-27"

# 查看同步状态
.\scripts\main.ps1 -Action "status"
```

## 功能特性

- ✅ 自动同步记忆
- ✅ 持续更新记录
- ✅ 随时回顾历史
- ✅ 状态检查
- ✅ 飞书聊天记录集成

## 测试

```powershell
Invoke-Pester -Path .\tests
```

## 许可证

MIT License
