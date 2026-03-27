# auto-memory-sync - Main Script
# Created: 2026-03-27 20:18
# Author: Yangyang

param(
    [Parameter(Mandatory=$true)]
    [string]$Action,
    
    [string]$Content,
    [string]$Date,
    [hashtable]$Params = @{}
)

Write-Host "Executing: $Action" -ForegroundColor Cyan

$memoryFile = "C:\Users\Administrator\.openclaw\workspace\memory\feishu-chat-history.md"
$logFile = "C:\Users\Administrator\.openclaw\workspace\memory\auto-sync-log.md"

switch ($Action) {
    "sync" {
        Write-Host "=== Sync Memory ===" -ForegroundColor Green
        
        if (-not $Content) {
            Write-Host "Please specify content: -Content 'xxx'" -ForegroundColor Red
            return
        }
        
        $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        $logEntry = "`n**$timestamp** - $Content"
        
        Add-Content -Path $logFile -Value $logEntry -Encoding UTF8
        
        if (Test-Path $memoryFile) {
            $content = Get-Content $memoryFile -Raw -Encoding UTF8
            if ($content -notmatch [regex]::Escape($Content)) {
                $content += "`n`n## $(Get-Date -Format 'yyyy-MM-dd')`n`n### $timestamp`n$Content"
                Set-Content -Path $memoryFile -Value $content -Encoding UTF8
            }
        }
        
        Write-Host "Memory synced" -ForegroundColor Green
        Write-Host "  Time: $timestamp" -ForegroundColor White
        Write-Host "  Content: $Content" -ForegroundColor White
    }
    
    "review" {
        Write-Host "=== Review Memory: $Date ===" -ForegroundColor Green
        
        if (-not $Date) {
            Write-Host "Please specify date: -Date '2026-03-27'" -ForegroundColor Red
            return
        }
        
        if (Test-Path $memoryFile) {
            $content = Get-Content $memoryFile -Raw -Encoding UTF8
            if ($content -match [regex]::Escape($Date)) {
                Write-Host "Found memory for $Date" -ForegroundColor Green
            } else {
                Write-Host "No memory found for $Date" -ForegroundColor Yellow
            }
        } else {
            Write-Host "Memory file not found" -ForegroundColor Red
        }
    }
    
    "status" {
        Write-Host "=== Sync Status ===" -ForegroundColor Green
        
        Write-Host "`nMemory File Status:" -ForegroundColor Yellow
        if (Test-Path $memoryFile) {
            $file = Get-Item $memoryFile
            Write-Host "  Feishu Chat History: OK" -ForegroundColor Green
            Write-Host "  File Size: $([math]::Round($file.Length/1KB, 2)) KB" -ForegroundColor White
            Write-Host "  Last Update: $($file.LastWriteTime)" -ForegroundColor White
        } else {
            Write-Host "  Feishu Chat History: FAIL" -ForegroundColor Red
        }
        
        if (Test-Path $logFile) {
            $file = Get-Item $logFile
            Write-Host "  Auto Sync Log: OK" -ForegroundColor Green
            Write-Host "  File Size: $([math]::Round($file.Length/1KB, 2)) KB" -ForegroundColor White
            Write-Host "  Last Update: $($file.LastWriteTime)" -ForegroundColor White
        } else {
            Write-Host "  Auto Sync Log: FAIL" -ForegroundColor Red
        }
        
        Write-Host "`nStatus check complete" -ForegroundColor Green
    }
    
    default {
        Write-Host "Unknown action: $Action" -ForegroundColor Red
        Write-Host "Available actions: sync, review, status" -ForegroundColor Yellow
    }
}
