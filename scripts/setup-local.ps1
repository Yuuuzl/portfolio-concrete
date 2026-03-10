$ErrorActionPreference = "Stop"

Set-Location "$PSScriptRoot\.."

Write-Host "[1/4] Build and start containers..."
docker compose up -d --build

Write-Host "[2/4] Install Concrete CMS project files (first run only)..."
docker compose exec app bash -lc "if [ ! -f composer.json ]; then composer create-project concretecms/composer .; else echo 'composer.json already exists, skipping create-project'; fi"

Write-Host "[3/4] Container status..."
docker compose ps

Write-Host "[4/4] Done. Open http://localhost:8080"
