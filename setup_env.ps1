# GraphRAG Virtual Environment Setup
# Run with: .\setup_env.ps1

$VenvName = "venv"
$RequirementsFile = "requirements.txt"

Write-Host "=== GraphRAG Environment Setup ===" -ForegroundColor Cyan

# Check Python
if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    Write-Host "[ERROR] Python not found. Install Python 3.10+ first." -ForegroundColor Red
    exit 1
}

$pyVersion = python --version 2>&1
Write-Host "[OK] $pyVersion" -ForegroundColor Green

# Create venv
if (Test-Path $VenvName) {
    Write-Host "[SKIP] venv already exists." -ForegroundColor Yellow
} else {
    Write-Host "[...] Creating virtual environment..." -ForegroundColor Cyan
    python -m venv $VenvName
    Write-Host "[OK] venv created." -ForegroundColor Green
}

# Install dependencies
Write-Host "[...] Installing dependencies from $RequirementsFile..." -ForegroundColor Cyan
& ".\$VenvName\Scripts\pip.exe" install --upgrade pip -q
& ".\$VenvName\Scripts\pip.exe" install -r $RequirementsFile

if ($LASTEXITCODE -eq 0) {
    Write-Host "[OK] All dependencies installed." -ForegroundColor Green
} else {
    Write-Host "[ERROR] pip install failed." -ForegroundColor Red
    exit 1
}

# Register Jupyter kernel
Write-Host "[...] Registering Jupyter kernel 'graphrag'..." -ForegroundColor Cyan
& ".\$VenvName\Scripts\python.exe" -m ipykernel install --user --name=graphrag --display-name "Python (graphrag)"
Write-Host "[OK] Kernel registered." -ForegroundColor Green

# .env reminder
if (-not (Test-Path ".env")) {
    Write-Host ""
    Write-Host "[!] Create a .env file with your API key:" -ForegroundColor Yellow
    Write-Host "    ANTHROPIC_API_KEY=sk-ant-..." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "=== Setup complete! ===" -ForegroundColor Cyan
Write-Host "To activate venv: .\venv\Scripts\Activate.ps1" -ForegroundColor White
Write-Host "To open notebook: jupyter notebook graphrag_pipeline.ipynb" -ForegroundColor White
Write-Host "Select kernel:    'Python (graphrag)' inside Jupyter" -ForegroundColor White
