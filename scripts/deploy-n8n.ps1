# Script PowerShell específico para desplegar n8N desde el catálogo de OpenShift

param(
    [Parameter(Mandatory=$false)]
    [string]$Namespace = "n8n",
    
    [Parameter(Mandatory=$false)]
    [string]$ReleaseName = "n8n"
)

Write-Host "🚀 Desplegando n8N desde el catálogo de OpenShift..." -ForegroundColor Green

# Ejecutar el script genérico con los parámetros de n8N
$scriptPath = Join-Path $PSScriptRoot "deploy-from-catalog.ps1"
& $scriptPath -ChartName "n8n" -Namespace $Namespace -ReleaseName $ReleaseName

Write-Host ""
Write-Host "📋 Información adicional para n8N:" -ForegroundColor Cyan
Write-Host "   - n8N estará disponible en el servicio: $ReleaseName"
Write-Host "   - Por defecto usa autenticación básica (admin/changeme)"
Write-Host "   - Los datos se persisten en un PVC"
Write-Host ""
Write-Host "Para obtener la URL de acceso:" -ForegroundColor Yellow
try {
    $null = oc version --client 2>$null
    Write-Host "  oc get route -n $Namespace"
    Write-Host "  oc expose svc/$ReleaseName -n $Namespace  # Si necesitas crear una Route"
} catch {
    Write-Host "  kubectl get svc -n $Namespace"
}

