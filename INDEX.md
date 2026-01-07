# Skaffolder Index - OpenShift Helm Chart Catalog

## 📁 Repository Structure

```
goldenpath-helmchart/
│
├── 📄 skaffolder.yaml              # Main Skaffolder definition
├── 📄 README.md                    # Main documentation
├── 📄 DEVELOPER_HUB_SETUP.md       # Developer Hub installation guide
├── 📄 app-config-example.yaml      # Configuration example
│
├── 📁 content/                     # Templates that will be generated
│   ├── catalog/
│   │   └── charts.json            # Catalog of available charts
│   │
│   ├── {{ values.applicationName }}-helm/    # Helm repo template
│   │   ├── Chart.yaml
│   │   ├── values.yaml
│   │   ├── templates/
│   │   │   ├── namespace.yaml
│   │   │   ├── route.yaml
│   │   │   └── _helpers.tpl
│   │   ├── README.md
│   │   └── .helmignore
│   │
│   └── {{ values.applicationName }}-gitops/  # GitOps repo template
│       ├── apps/
│       │   ├── {{ values.applicationName }}-app.yaml
│       │   └── kustomization.yaml
│       ├── README.md
│       └── .gitignore
│
├── 📁 catalog/                     # Symbolic catalog (reference)
│   ├── catalog.yaml
│   └── n8n-values.yaml
│
├── 📁 templates/                   # Original Helm templates (legacy)
│   ├── deployment.yaml
│   ├── namespace.yaml
│   ├── route.yaml
│   └── _helpers.tpl
│
├── 📁 scripts/                     # Manual deployment scripts
│   ├── deploy-from-catalog.sh
│   ├── deploy-from-catalog.ps1
│   ├── deploy-n8n.sh
│   ├── deploy-n8n.ps1
│   └── deploy-with-template.sh
│
├── 📁 examples/                    # Usage examples
│   └── n8n-deployment-example.yaml
│
├── Chart.yaml                      # Original chart (legacy)
├── values.yaml                     # Original values (legacy)
├── Makefile                        # Make commands
└── .gitignore
```

## 🎯 Key Files

### For Developer Hub

1. **`skaffolder.yaml`** - Skaffolder definition with:
   - Interactive form
   - Input parameters
   - Execution steps (fetch, publish, register)
   - Output with links

2. **`content/`** - Templates that are generated:
   - Helm repository with Chart.yaml and values.yaml
   - GitOps repository with ArgoCD Application
   - READMEs and configurations

3. **`content/catalog/charts.json`** - Catalog of available charts

### For Manual Use (Legacy)

- `Chart.yaml`, `values.yaml` - To use as Helm chart directly
- `scripts/` - Scripts for manual deployment
- `catalog/` - Catalog reference

## 🚀 Workflow

### 1. User completes form in Developer Hub
   - Selects Helm chart from catalog
   - Configures parameters (namespace, repos, etc.)

### 2. Developer Hub executes Skaffolder
   - **Fetch**: Generates templates from `content/`
   - **Publish Helm**: Creates `{app}-helm` repo in Git
   - **Publish GitOps**: Creates `{app}-gitops` repo in Git
   - **Register**: Registers Application in ArgoCD

### 3. Result
   - Two Git repositories created
   - ArgoCD Application registered
   - Automatic synchronization (if configured)

## 📝 Important Notes

### Template Syntax

- **In `skaffolder.yaml`**: Use `${{ parameters.xxx }}` for references
- **In `content/` files**: Use `{{ values.xxx }}` (Nunjucks)
- **In Helm templates**: Use `{{ .Values.xxx }}` (Go templates)

### File Names with Templates

Directory and file names like `{{ values.applicationName }}-helm/` are processed by Backstage before creating files. This allows generating dynamic names based on the form.

### Chart Catalog

The catalog is defined in:
- `content/catalog/charts.json` - For Skaffolder reference
- `catalog/catalog.yaml` - For manual reference (legacy)

To add a new chart:
1. Add entry in `charts.json`
2. Add to enum in `skaffolder.yaml`
3. Optionally create `catalog/{chart}-values.yaml`

## 🔗 Quick Links

- [Main README](README.md) - Complete documentation
- [Installation Guide](DEVELOPER_HUB_SETUP.md) - How to configure in Developer Hub
- [Configuration Example](app-config-example.yaml) - Developer Hub configuration

## 🆘 Support

For issues or questions:
1. Review `DEVELOPER_HUB_SETUP.md` for troubleshooting
2. Verify template syntax
3. Check Developer Hub logs
4. Consult Backstage Skaffolder documentation
