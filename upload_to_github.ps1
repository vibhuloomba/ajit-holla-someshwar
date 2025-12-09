# PowerShell script to upload project to GitHub
# Make sure Git is installed before running this script

Write-Host "Starting GitHub upload process..." -ForegroundColor Green

# Check if git is available
try {
    $gitVersion = git --version
    Write-Host "Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Git is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install Git from https://git-scm.com/downloads" -ForegroundColor Yellow
    exit 1
}

# Initialize git if not already done
if (-not (Test-Path ".git")) {
    Write-Host "Initializing git repository..." -ForegroundColor Yellow
    git init
} else {
    Write-Host "Git repository already initialized" -ForegroundColor Green
}

# Add remote (remove existing if present)
Write-Host "Setting up remote repository..." -ForegroundColor Yellow
git remote remove origin 2>$null
git remote add origin https://github.com/vibhuloomba/ajit-holla-someshwar.git

# Add all files
Write-Host "Adding files to git..." -ForegroundColor Yellow
git add .

# Check if there are changes to commit
$status = git status --porcelain
if ($status) {
    Write-Host "Committing files..." -ForegroundColor Yellow
    git commit -m "Initial commit: Static archive of Ajit Holla Someshwar story page"
    
    # Set branch to main
    git branch -M main
    
    Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
    Write-Host "You may be prompted for your GitHub credentials" -ForegroundColor Cyan
    git push -u origin main
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`nSUCCESS! Files uploaded to GitHub!" -ForegroundColor Green
        Write-Host "Repository: https://github.com/vibhuloomba/ajit-holla-someshwar" -ForegroundColor Cyan
        Write-Host "`nNext steps:" -ForegroundColor Yellow
        Write-Host "1. Go to: https://github.com/vibhuloomba/ajit-holla-someshwar/settings/pages" -ForegroundColor White
        Write-Host "2. Under 'Source', select branch: main" -ForegroundColor White
        Write-Host "3. Select folder: / (root)" -ForegroundColor White
        Write-Host "4. Click 'Save'" -ForegroundColor White
        Write-Host "5. Your site will be at: https://vibhuloomba.github.io/ajit-holla-someshwar/" -ForegroundColor Cyan
    } else {
        Write-Host "`nERROR: Push failed. Please check your credentials and try again." -ForegroundColor Red
        Write-Host "You may need to use a Personal Access Token instead of password." -ForegroundColor Yellow
    }
} else {
    Write-Host "No changes to commit. Repository is up to date." -ForegroundColor Green
}

