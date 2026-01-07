# Golden Path - Skaffolder for OpenShift Catalog Helm Charts

This repository is a **Skaffolder** for Red Hat Developer Hub that allows deploying Helm charts from the OpenShift catalog through an interactive form, automatically generating two repositories:

1. **Helm Repository** (`{applicationName}-helm`): Contains the configured Helm chart
2. **GitOps Repository** (`{applicationName}-gitops`): Contains ArgoCD configuration for continuous management

## 📋 Description

This Skaffolder enables developers to:
- Select a Helm chart from the OpenShift catalog through a form
- Configure basic parameters (namespace, version, etc.)
- Automatically generate Git repositories for Helm and GitOps
- Configure ArgoCD for automatic update management

## 🏗️ Skaffolder Structure

```
.
├── skaffolder.yaml                    # Skaffolder definition and form
├── content/                           # Templates that will be generated
│   ├── catalog/
│   │   └── charts.json               # Catalog of available charts
│   ├── {{ values.applicationName }}-helm/    # Helm repo template
│   │   ├── Chart.yaml
│   │   ├── values.yaml
│   │   ├── templates/
│   │   └── README.md
│   └── {{ values.applicationName }}-gitops/   # GitOps repo template
│       ├── apps/
│       │   ├── {{ values.applicationName }}-app.yaml
│       │   └── kustomization.yaml
│       └── README.md
└── README.md
```

## 🚀 Installation in Developer Hub

### 1. Import the Skaffolder

To use this Skaffolder in Red Hat Developer Hub:

1. **Clone this repository** in a location accessible by Developer Hub
2. **Register the template** in Developer Hub:

```yaml
# In Developer Hub configuration (app-config.yaml)
catalog:
  locations:
    - type: url
      target: https://github.com/your-org/goldenpath-helmchart/skaffolder.yaml
```

Or using the Developer Hub UI:
- Go to **Software Catalog** → **Create Component**
- Select **Register Existing Component**
- Provide the repository URL

### 2. Configure Permissions

Make sure you have configured:
- GitHub/GitLab permissions to create repositories
- Access to ArgoCD in the `openshift-gitops` namespace
- Permissions to create namespaces in OpenShift

## 📝 Form Usage

When a developer uses this Skaffolder from Developer Hub, they will see a form with the following sections:

### 1. Application Information
- **Application Name**: Unique name for the application
- **Helm Chart from Catalog**: Dropdown with available charts (n8n, PostgreSQL, Redis, etc.)
- **Chart Version**: Specific version (optional)
- **Namespace**: OpenShift namespace where it will be deployed

### 2. Repository Configuration
- **Git Repository Base URL**: Base URL where repositories will be created
- **Git Provider**: GitHub, GitLab, Bitbucket, Azure DevOps

### 3. GitOps Configuration
- **ArgoCD Namespace**: Namespace where ArgoCD is located (default: openshift-gitops)
- **Sync Policy**: Automatic or Manual

### 4. Advanced Configuration
- **Enable OpenShift Route**: Create Route for external access
- **Route Host**: Custom host (optional)
- **Storage Size**: PVC size

## 🎯 Result

After completing the form, the following are generated:

### Helm Repository (`{applicationName}-helm`)
- `Chart.yaml` with dependency on the catalog chart
- `values.yaml` configured with form parameters
- Namespace and Route templates (if enabled)
- README with instructions

### GitOps Repository (`{applicationName}-gitops`)
- `apps/{applicationName}-app.yaml`: ArgoCD Application
- `apps/kustomization.yaml`: Kustomize configuration
- README with GitOps instructions

### ArgoCD Registration
- The Application is automatically registered in ArgoCD
- ArgoCD begins monitoring the Helm repository
- Changes sync according to the configured policy

## 📦 Available Charts in Catalog

The form includes the following charts from the OpenShift catalog:

- **n8n** - Workflow Automation
- **PostgreSQL** - Database
- **Redis** - Cache
- **MongoDB** - NoSQL Database
- **MySQL** - Database
- **MariaDB** - Database
- **Elasticsearch** - Search Engine
- **Grafana** - Monitoring
- **Prometheus** - Monitoring
- **Jenkins** - CI/CD
- **GitLab** - Git Repository
- **SonarQube** - Code Quality
- **Nexus** - Artifact Repository
- **Vault** - Secrets Management
- **Consul** - Service Discovery

## 🔧 Customization

### Add a New Chart to Catalog

1. Edit `content/catalog/charts.json` and add the chart entry
2. Update `skaffolder.yaml` by adding the chart to the `helmChartName` enum

Example:
```json
{
  "name": "new-chart",
  "displayName": "New Chart - Description",
  "description": "Chart description",
  "repository": "https://charts.bitnami.com/bitnami",
  "category": "category",
  "defaultValues": {
    "key": "value"
  }
}
```

### Modify the Form

Edit `skaffolder.yaml` to:
- Add new fields to the form
- Modify validations
- Change default values
- Add new steps to the process

## 🔄 GitOps Workflow

1. **Developer completes the form** in Developer Hub
2. **Repositories are generated** (Helm and GitOps)
3. **ArgoCD detects the Application** and begins monitoring
4. **Future changes**: 
   - Edit `values.yaml` in the Helm repo
   - Commit and push
   - ArgoCD syncs automatically (if in automatic mode)

## 📚 Additional Resources

- [Red Hat Developer Hub Documentation](https://docs.redhat.com/en/documentation/red_hat_developer_hub/)
- [Backstage Skaffolder Documentation](https://backstage.io/docs/features/software-catalog/descriptor-format#specschemaskaffolder)
- [ArgoCD Documentation](https://argo-cd.readthedocs.io/)
- [OpenShift GitOps](https://docs.openshift.com/container-platform/latest/cicd/gitops/)

## 🤝 Contributions

To add new charts or improve the Skaffolder:

1. Add the chart in `content/catalog/charts.json`
2. Update `skaffolder.yaml` with the new chart
3. Test the complete flow in Developer Hub
4. Document the changes

## 📄 License

This template is free to use for internal projects.
