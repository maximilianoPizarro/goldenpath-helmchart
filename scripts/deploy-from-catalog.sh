#!/bin/bash

# Script para desplegar un Helm chart desde el catálogo de OpenShift
# Uso: ./deploy-from-catalog.sh <chart-name> [namespace] [release-name]

set -e

CHART_NAME=${1:-"n8n"}
NAMESPACE=${2:-"default"}
RELEASE_NAME=${3:-"$CHART_NAME"}
CATALOG_REPO="https://charts.bitnami.com/bitnami"

echo "🚀 Desplegando $CHART_NAME desde el catálogo de OpenShift..."
echo "   Namespace: $NAMESPACE"
echo "   Release: $RELEASE_NAME"
echo "   Repositorio: $CATALOG_REPO"

# Verificar que Helm esté instalado
if ! command -v helm &> /dev/null; then
    echo "❌ Helm no está instalado. Por favor instálalo primero."
    exit 1
fi

# Verificar que kubectl/oc esté instalado
if ! command -v oc &> /dev/null && ! command -v kubectl &> /dev/null; then
    echo "❌ OpenShift CLI (oc) o kubectl no está instalado."
    exit 1
fi

# Agregar el repositorio de Bitnami (ejemplo de catálogo común)
echo "📦 Agregando repositorio de Helm..."
helm repo add bitnami "$CATALOG_REPO" || true
helm repo update

# Crear namespace si no existe
echo "📁 Creando namespace si no existe..."
if command -v oc &> /dev/null; then
    oc create namespace "$NAMESPACE" || true
else
    kubectl create namespace "$NAMESPACE" || true
fi

# Verificar si hay un archivo de valores específico
VALUES_FILE=""
if [ -f "catalog/${CHART_NAME}-values.yaml" ]; then
    VALUES_FILE="catalog/${CHART_NAME}-values.yaml"
    echo "📝 Usando valores personalizados de: $VALUES_FILE"
fi

# Desplegar el chart
echo "🔧 Desplegando chart..."
if [ -n "$VALUES_FILE" ]; then
    helm install "$RELEASE_NAME" "bitnami/$CHART_NAME" \
        --namespace "$NAMESPACE" \
        --values "$VALUES_FILE" \
        --wait
else
    helm install "$RELEASE_NAME" "bitnami/$CHART_NAME" \
        --namespace "$NAMESPACE" \
        --wait
fi

echo "✅ Despliegue completado!"
echo ""
echo "Para ver el estado del despliegue:"
echo "  helm status $RELEASE_NAME -n $NAMESPACE"
echo ""
echo "Para ver los pods:"
if command -v oc &> /dev/null; then
    echo "  oc get pods -n $NAMESPACE"
else
    echo "  kubectl get pods -n $NAMESPACE"
fi

