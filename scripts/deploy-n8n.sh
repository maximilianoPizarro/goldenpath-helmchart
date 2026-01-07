#!/bin/bash

# Script específico para desplegar n8N desde el catálogo de OpenShift
# Este script usa los valores por defecto del catálogo

set -e

NAMESPACE=${1:-"n8n"}
RELEASE_NAME=${2:-"n8n"}

echo "🚀 Desplegando n8N desde el catálogo de OpenShift..."

# Ejecutar el script genérico con los parámetros de n8N
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
"$SCRIPT_DIR/deploy-from-catalog.sh" "n8n" "$NAMESPACE" "$RELEASE_NAME"

echo ""
echo "📋 Información adicional para n8N:"
echo "   - n8N estará disponible en el servicio: $RELEASE_NAME"
echo "   - Por defecto usa autenticación básica (admin/changeme)"
echo "   - Los datos se persisten en un PVC"
echo ""
echo "Para obtener la URL de acceso:"
if command -v oc &> /dev/null; then
    echo "  oc get route -n $NAMESPACE"
    echo "  oc expose svc/$RELEASE_NAME -n $NAMESPACE  # Si necesitas crear una Route"
fi

