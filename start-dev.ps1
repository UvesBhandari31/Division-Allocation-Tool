# Start Development Environment Script
# This script starts both the React frontend and Flask backend

Write-Host "🚀 Starting Student Division Allocation Tool..." -ForegroundColor Green
Write-Host ""

# Check if Python is installed
try {
    $pythonVersion = python --version 2>&1
    Write-Host "✅ Python found: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Python not found. Please install Python 3.8+ and try again." -ForegroundColor Red
    exit 1
}

# Check if Node.js is installed
try {
    $nodeVersion = node --version 2>&1
    Write-Host "✅ Node.js found: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Node.js not found. Please install Node.js and try again." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "📦 Installing dependencies..." -ForegroundColor Yellow

# Install Python dependencies
Write-Host "Installing Python dependencies..." -ForegroundColor Cyan
Set-Location backend
pip install -r requirements.txt
Set-Location ..

# Install Node.js dependencies
Write-Host "Installing Node.js dependencies..." -ForegroundColor Cyan
npm install

Write-Host ""
Write-Host "🔧 Starting services..." -ForegroundColor Yellow

# Start Flask backend in background
Write-Host "Starting Flask backend on http://localhost:5000..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd backend; python app.py"

# Wait a moment for Flask to start
Start-Sleep -Seconds 3

# Start React frontend
Write-Host "Starting React frontend on http://localhost:8080..." -ForegroundColor Cyan
npm run dev

Write-Host ""
Write-Host "🎉 Development environment started!" -ForegroundColor Green
Write-Host "• Frontend: http://localhost:8080" -ForegroundColor White
Write-Host "• Backend API: http://localhost:5000" -ForegroundColor White
Write-Host ""
Write-Host "Press Ctrl+C to stop all services" -ForegroundColor Yellow 