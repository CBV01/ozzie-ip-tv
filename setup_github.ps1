# Ozzie IP TV - GitHub Setup Script
# This script will help you push your project to GitHub

Write-Host "=== Ozzie IP TV - GitHub Setup ===" -ForegroundColor Cyan
Write-Host ""

# Get GitHub username
Write-Host "Enter your GitHub username:" -ForegroundColor Yellow
$githubUsername = Read-Host

# Confirm repository name
Write-Host ""
Write-Host "Repository name will be: ozzie-ip-tv" -ForegroundColor Green
Write-Host "Make sure you've created this repository on GitHub first!" -ForegroundColor Red
Write-Host ""
Write-Host "Have you created the repository on GitHub? (y/n)" -ForegroundColor Yellow
$confirm = Read-Host

if ($confirm -ne "y") {
    Write-Host ""
    Write-Host "Please create the repository first:" -ForegroundColor Red
    Write-Host "1. Go to https://github.com/new" -ForegroundColor White
    Write-Host "2. Repository name: ozzie-ip-tv" -ForegroundColor White
    Write-Host "3. Set to PUBLIC (required for free Codemagic)" -ForegroundColor White
    Write-Host "4. Don't initialize with README" -ForegroundColor White
    Write-Host "5. Click 'Create repository'" -ForegroundColor White
    Write-Host ""
    Write-Host "Then run this script again!" -ForegroundColor Yellow
    exit
}

Write-Host ""
Write-Host "Setting up Git repository..." -ForegroundColor Cyan

# Navigate to project directory
Set-Location "C:\Users\owner\OneDrive\Desktop\App Decompile\ozzie_ip_tv"

# Check if git is initialized
if (-not (Test-Path ".git")) {
    Write-Host "Initializing Git..." -ForegroundColor Yellow
    git init
}

# Add all files
Write-Host "Adding files..." -ForegroundColor Yellow
git add .

# Commit
Write-Host "Creating commit..." -ForegroundColor Yellow
git commit -m "Initial commit - Ozzie IP TV Flutter app"

# Add remote
$remoteUrl = "https://github.com/$githubUsername/ozzie-ip-tv.git"
Write-Host "Adding remote: $remoteUrl" -ForegroundColor Yellow

# Remove existing remote if it exists
git remote remove origin 2>$null

git remote add origin $remoteUrl

# Set branch to main
git branch -M main

# Push to GitHub
Write-Host ""
Write-Host "Pushing to GitHub..." -ForegroundColor Cyan
Write-Host "You may be asked to authenticate with GitHub" -ForegroundColor Yellow
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "=== SUCCESS! ===" -ForegroundColor Green
    Write-Host ""
    Write-Host "Your code is now on GitHub!" -ForegroundColor Green
    Write-Host "Repository URL: https://github.com/$githubUsername/ozzie-ip-tv" -ForegroundColor White
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Cyan
    Write-Host "1. Go to https://codemagic.io" -ForegroundColor White
    Write-Host "2. Sign up with GitHub" -ForegroundColor White
    Write-Host "3. Add your ozzie-ip-tv repository" -ForegroundColor White
    Write-Host "4. Start a build!" -ForegroundColor White
    Write-Host ""
    Write-Host "See codemagic_guide.md for detailed instructions" -ForegroundColor Yellow
} else {
    Write-Host ""
    Write-Host "=== ERROR ===" -ForegroundColor Red
    Write-Host "Failed to push to GitHub" -ForegroundColor Red
    Write-Host ""
    Write-Host "Common issues:" -ForegroundColor Yellow
    Write-Host "- Repository doesn't exist on GitHub" -ForegroundColor White
    Write-Host "- Wrong username" -ForegroundColor White
    Write-Host "- Authentication failed" -ForegroundColor White
    Write-Host ""
    Write-Host "Please check and try again" -ForegroundColor Yellow
}
