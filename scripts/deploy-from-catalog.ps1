# Script PowerShell para desplegar un Helm chart desde el catálogo de OpenShift
# Uso: .\deploy-from-catalog.ps1 -ChartName <chart-name> [-Namespace <namespace>] [-ReleaseName <release-name>]

param(
    [Parameter(Mandatory=$false)]
    [string]$ChartName = "n8n",
    
    [Parameter(Mandatory=$false)]
    [string]$Namespace = "default",
    
    [Parameter(Mandatory=$false)]
    [string]$ReleaseName = $ChartName,
    
    [Parameter(Mandatory=$false)]
    [string]$CatalogRepo = "https://charts.bitnami.com/bitnami"
)

Write-Host "🚀 Desplegando $ChartName desde el catálogo de OpenShift..." -ForegroundColor Green
Write-Host "   Namespace: $Namespace"
Write-Host "   Release: $ReleaseName"
Write-Host "   Repositorio: $CatalogRepo"

# Verificar que Helm esté instalado
try {
    $helmVersion = helm version --short
    Write-Host "✅ Helm encontrado: $helmVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Helm no está instalado. Por favor instálalo primero." -ForegroundColor Red
    exit 1
}

# Verificar que kubectl/oc esté instalado
$ocInstalled = $false
$kubectlInstalled = $false

try {
    $ocVersion = oc version --client
    $ocInstalled = $true
    Write-Host "✅ OpenShift CLI (oc) encontrado" -ForegroundColor Green
} catch {
    try {
        $kubectlVersion = kubectl version --client
        $kubectlInstalled = $true
        Write-Host "✅ kubectl encontrado" -ForegroundColor Green
    } catch {
        Write-Host "❌ OpenShift CLI (oc) o kubectl no está instalado." -ForegroundColor Red
        exit 1
    }
}

# Agregar el repositorio de Bitnami
Write-Host "📦 Agregando repositorio de Helm..." -ForegroundColor Cyan
helm repo add bitnami $CatalogRepo 2>$null
helm repo update

# Crear namespace si no existe
Write-Host "📁 Creando namespace si no existe..." -ForegroundColor Cyan
if ($ocInstalled) {
    oc create namespace $Namespace 2>$null
} else {
    kubectl create namespace $Namespace 2>$null
}

# Verificar si hay un archivo de valores específico
$valuesFile = "catalog\$ChartName-values.yaml"
$useValues = $false

if (Test-Path $valuesFile) {
    $useValues = $true
    Write-Host "📝 Usando valores personalizados de: $valuesFile" -ForegroundColor Cyan
}

# Desplegar el chart
Write-Host "🔧 Desplegando chart..." -ForegroundColor Cyan
if ($useValues) {
    helm install $ReleaseName "bitnami/$ChartName" `
        --namespace $Namespace `
        --values $valuesFile `
        --wait
} else {
    helm install $ReleaseName "bitnami/$ChartName" `
        --namespace $Namespace `
        --wait
}

Write-Host "✅ Despliegue completado!" -ForegroundColor Green
Write-Host ""
Write-Host "Para ver el estado del despliegue:" -ForegroundColor Yellow
Write-Host "  helm status $ReleaseName -n $Namespace"
Write-Host ""
Write-Host "Para ver los pods:" -ForegroundColor Yellow
if ($ocInstalled) {
    Write-Host "  oc get pods -n $Namespace"
} else {
    Write-Host "  kubectl get pods -n $Namespace"
}

