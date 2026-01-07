#!/bin/bash

# Script para usar el template de este repo para desplegar un chart del catálogo
# Este script usa el template de goldenpath-helmchart y lo combina con valores del catálogo

set -e

CHART_NAME=${1:-"n8n"}
NAMESPACE=${2:-"default"}
RELEASE_NAME=${3:-"$CHART_NAME"}

echo "🚀 Desplegando usando el template de goldenpath-helmchart..."

# Verificar que Helm esté instalado
if ! command -v helm &> /dev/null; then
    echo "❌ Helm no está instalado."
    exit 1
fi

# Crear un archivo de valores temporal combinando el template con los valores del catálogo
TEMP_VALUES=$(mktemp)
cat > "$TEMP_VALUES" <<EOF
catalog:
  chartName: "$CHART_NAME"
application:
  name: "$CHART_NAME"
namespace:
  name: "$NAMESPACE"
  create: true
EOF

# Si existe un archivo de valores específico del catálogo, combinarlo
if [ -f "catalog/${CHART_NAME}-values.yaml" ]; then
    echo "📝 Combinando valores del catálogo..."
    yq eval-all '. as $item ireduce ({}; . * $item)' "$TEMP_VALUES" "catalog/${CHART_NAME}-values.yaml" > "${TEMP_VALUES}.merged"
    mv "${TEMP_VALUES}.merged" "$TEMP_VALUES"
fi

# Desplegar usando el template
echo "🔧 Desplegando con el template..."
helm install "$RELEASE_NAME" . \
    --namespace "$NAMESPACE" \
    --values "$TEMP_VALUES" \
    --wait

rm "$TEMP_VALUES"

echo "✅ Despliegue completado!"

