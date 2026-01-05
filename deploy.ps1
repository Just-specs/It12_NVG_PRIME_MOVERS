# NVG Prime Dispatch - Deployment Script
# Run this to commit and push your code to trigger Render deployment

Write-Host "?? NVG PRIME DISPATCH - DEPLOYMENT SCRIPT" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# Check if we're in the right directory
if (-not (Test-Path "artisan")) {
    Write-Host "? Error: Not in Laravel project directory!" -ForegroundColor Red
    Write-Host "Please run this script from the project root." -ForegroundColor Yellow
    exit 1
}

Write-Host "?? Checking git status..." -ForegroundColor Yellow
git status

Write-Host ""
Write-Host "?? Files ready to commit." -ForegroundColor Green
Write-Host ""

# Confirm deployment
$confirm = Read-Host "Do you want to deploy to production? (yes/no)"
if ($confirm -ne "yes") {
    Write-Host "? Deployment cancelled." -ForegroundColor Red
    exit 0
}

Write-Host ""
Write-Host "?? Staging all changes..." -ForegroundColor Yellow
git add .

Write-Host ""
Write-Host "?? Enter commit message (or press Enter for default):"
$message = Read-Host
if ([string]::IsNullOrWhiteSpace($message)) {
    $message = "chore: production deployment - 2026-01-05 22:00"
}

Write-Host ""
Write-Host "?? Committing changes..." -ForegroundColor Yellow
git commit -m "$message"

Write-Host ""
Write-Host "?? Pushing to GitHub (this will trigger Render deployment)..." -ForegroundColor Yellow
git push origin main

Write-Host ""
Write-Host "? Code pushed successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "?? Next steps:" -ForegroundColor Cyan
Write-Host "1. Go to your Render dashboard: https://dashboard.render.com" -ForegroundColor White
Write-Host "2. Watch the deployment logs" -ForegroundColor White
Write-Host "3. Wait 5-10 minutes for build to complete" -ForegroundColor White
Write-Host "4. Test your application at your Render URL" -ForegroundColor White
Write-Host ""
Write-Host "?? Deployment initiated!" -ForegroundColor Green
