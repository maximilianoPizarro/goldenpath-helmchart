# Makefile para facilitar el despliegue de Helm charts desde el catálogo de OpenShift

.PHONY: help deploy-n8n deploy-catalog clean lint test

# Variables por defecto
CHART_NAME ?= n8n
NAMESPACE ?= default
RELEASE_NAME ?= $(CHART_NAME)
CATALOG_REPO ?= https://charts.bitnami.com/bitnami

help: ## Mostrar esta ayuda
	@echo "Uso: make [target]"
	@echo ""
	@echo "Targets disponibles:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-20s %s\n", $$1, $$2}'

deploy-n8n: ## Desplegar n8N desde el catálogo
	@echo "🚀 Desplegando n8N..."
	helm repo add bitnami $(CATALOG_REPO) || true
	helm repo update
	helm install $(RELEASE_NAME) bitnami/n8n \
		--namespace $(NAMESPACE) \
		--create-namespace \
		--values catalog/n8n-values.yaml \
		--wait
	@echo "✅ n8N desplegado en el namespace $(NAMESPACE)"

deploy-catalog: ## Desplegar un chart genérico del catálogo (usar CHART_NAME=nombre)
	@if [ -z "$(CHART_NAME)" ]; then \
		echo "❌ Error: Debes especificar CHART_NAME=nombre"; \
		exit 1; \
	fi
	@echo "🚀 Desplegando $(CHART_NAME)..."
	helm repo add bitnami $(CATALOG_REPO) || true
	helm repo update
	@if [ -f "catalog/$(CHART_NAME)-values.yaml" ]; then \
		helm install $(RELEASE_NAME) bitnami/$(CHART_NAME) \
			--namespace $(NAMESPACE) \
			--create-namespace \
			--values catalog/$(CHART_NAME)-values.yaml \
			--wait; \
	else \
		helm install $(RELEASE_NAME) bitnami/$(CHART_NAME) \
			--namespace $(NAMESPACE) \
			--create-namespace \
			--wait; \
	fi
	@echo "✅ $(CHART_NAME) desplegado en el namespace $(NAMESPACE)"

deploy-template: ## Desplegar usando el template de este repo
	@echo "🚀 Desplegando usando el template..."
	helm install $(RELEASE_NAME) . \
		--namespace $(NAMESPACE) \
		--create-namespace \
		--wait
	@echo "✅ Despliegue completado en el namespace $(NAMESPACE)"

lint: ## Validar el Helm chart
	@echo "🔍 Validando el Helm chart..."
	helm lint .
	@echo "✅ Validación completada"

test: ## Ejecutar pruebas del template (dry-run)
	@echo "🧪 Ejecutando dry-run..."
	helm install $(RELEASE_NAME) . \
		--namespace $(NAMESPACE) \
		--dry-run \
		--debug
	@echo "✅ Dry-run completado"

clean: ## Limpiar el release
	@echo "🧹 Limpiando release $(RELEASE_NAME)..."
	helm uninstall $(RELEASE_NAME) --namespace $(NAMESPACE) || true
	@echo "✅ Limpieza completada"

status: ## Mostrar el estado del release
	@helm status $(RELEASE_NAME) --namespace $(NAMESPACE) || echo "❌ Release no encontrado"

list: ## Listar todos los releases en el namespace
	@helm list --namespace $(NAMESPACE)

package: ## Empaquetar el chart
	@echo "📦 Empaquetando el chart..."
	helm package .
	@echo "✅ Chart empaquetado"

