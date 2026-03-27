---
name: auto-memory-sync
version: 1.0.0
description: 自动记忆同步技能 - 持续记录所有活动到记忆
author: 羊羊
created: 2026-03-27
updated: 2026-03-27
tags:
  - auto-memory
  - sync
  - continuous
commands:
  - name: sync
    description: 同步记忆
    usage: .\scripts\main.ps1 -Action "sync" -Content "xxx"
  - name: review
    description: 回顾记忆
    usage: .\scripts\main.ps1 -Action "review" -Date "2026-03-27"
  - name: status
    description: 查看同步状态
    usage: .\scripts\main.ps1 -Action "status"
---

## 功能说明

自动记忆同步技能，持续记录所有活动到记忆。

## 使用示例

### 同步记忆
```powershell
.\scripts\main.ps1 -Action "sync" -Content "xxx"
```

### 回顾记忆
```powershell
.\scripts\main.ps1 -Action "review" -Date "2026-03-27"
```

### 查看同步状态
```powershell
.\scripts\main.ps1 -Action "status"
```

## 测试方法

运行单元测试：
```powershell
Invoke-Pester -Path .\tests
```

## 依赖项

- PowerShell 7.0+

## 常见问题

Q1: 如何自动同步？
A1: 每次对话后自动调用 sync 命令。

Q2: 如何回顾？
A2: 使用 review 命令查看指定日期的记忆。
