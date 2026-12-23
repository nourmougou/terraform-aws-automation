
$ErrorActionPreference = "Stop"

Write-Host "Starting Terraform validation..." -ForegroundColor Cyan

Write-Host "`n1. Checking Terraform formatting..."
terraform fmt -check -recursive
if ($LASTEXITCODE -ne 0) {
    throw "Terraform formatting check failed."
}

Write-Host "`n2. Initializing Terraform..."
terraform init -backend=false
if ($LASTEXITCODE -ne 0) {
    throw "Terraform initialization failed."
}

Write-Host "`n3. Validating Terraform configuration..."
terraform validate
if ($LASTEXITCODE -ne 0) {
    throw "Terraform validation failed."
}

Write-Host "`nAll Terraform checks passed!" -ForegroundColor Green
