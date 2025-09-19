<#
Builds the Docker image and scans it with Trivy if available.
Usage: .\scan.ps1
#>
param()

$imageName = "secure-node-mongo-demo:local"

Write-Host "Building Docker image $imageName..."
docker build -t $imageName .

if (Get-Command trivy -ErrorAction SilentlyContinue) {
  Write-Host "Running Trivy scan (fail on CRITICAL)..."
  trivy image --severity CRITICAL --exit-code 1 $imageName
  if ($LASTEXITCODE -ne 0) {
    Write-Error "Trivy found critical issues. Fix before pushing."
    exit 1
  }
  Write-Host "Trivy scan passed (no CRITICAL findings)."
} else {
  Write-Warning "Trivy not found on PATH. Install Trivy or run scans in CI."
}
