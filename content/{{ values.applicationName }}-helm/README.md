# {{ values.applicationName }} - Helm Chart

This repository contains the Helm chart to deploy **{{ values.applicationName }}** on OpenShift.

## 📋 Information

- **Base Chart**: {{ values.helmChartName }} from OpenShift catalog
- **Version**: {{ values.chartVersion or "latest" }}
- **Namespace**: {{ values.namespace }}

## 🚀 Deployment

### Prerequisites

- Helm 3.x
- Access to an OpenShift cluster
- Helm repository configured

### Installation

```bash
# Add Bitnami repository
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo update

# Install the chart
helm install {{ values.applicationName }} . \
  --namespace {{ values.namespace }} \
  --create-namespace
```

### Update

```bash
helm upgrade {{ values.applicationName }} . \
  --namespace {{ values.namespace }}
```

### Uninstallation

```bash
helm uninstall {{ values.applicationName }} \
  --namespace {{ values.namespace }}
```

## ⚙️ Configuration

Edit the `values.yaml` file to customize the configuration according to your needs.

## 📚 Resources

- [Helm Documentation](https://helm.sh/docs/)
- [OpenShift Documentation](https://docs.openshift.com/)
