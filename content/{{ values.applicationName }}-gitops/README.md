# {{ values.applicationName }} - GitOps Repository

This repository contains the GitOps configuration for **{{ values.applicationName }}** using ArgoCD.

## 📋 Information

- **Application**: {{ values.applicationName }}
- **Namespace**: {{ values.namespace }}
- **ArgoCD Namespace**: {{ values.gitopsNamespace }}
- **Helm Repository**: {{ values.gitRepoUrl }}/{{ values.applicationName }}-helm
- **Synchronization**: {{ values.syncPolicy }}

## 🎯 Purpose

This GitOps repository manages the deployment and updates of {{ values.applicationName }} on OpenShift through ArgoCD.

## 🔄 Workflow

1. **Update Helm Chart**: Make changes in the `{{ values.applicationName }}-helm` repository
2. **Commit and Push**: Changes are automatically synchronized (if syncPolicy is automatic)
3. **ArgoCD Syncs**: ArgoCD detects changes and applies them to the cluster

## 📝 Structure

```
.
├── apps/
│   ├── {{ values.applicationName }}-app.yaml  # ArgoCD Application definition
│   └── kustomization.yaml                      # Kustomization for ArgoCD
└── README.md
```

## ⚙️ Configuration

### Automatic Synchronization

If `syncPolicy` is configured as `automatic`, ArgoCD:
- Detects changes automatically
- Applies changes without manual intervention
- Performs auto-healing if there are deviations

### Manual Synchronization

If `syncPolicy` is configured as `manual`, you need to:
1. Go to the ArgoCD console
2. Select the `{{ values.applicationName }}` application
3. Click "Sync" to apply changes

## 🔍 Verification

### View Status in ArgoCD

```bash
oc get application {{ values.applicationName }} -n {{ values.gitopsNamespace }}
```

### View Deployed Resources

```bash
oc get all -n {{ values.namespace }}
```

### View Synchronization Status

```bash
oc describe application {{ values.applicationName }} -n {{ values.gitopsNamespace }}
```

## 📚 Resources

- [ArgoCD Documentation](https://argo-cd.readthedocs.io/)
- [OpenShift GitOps](https://docs.openshift.com/container-platform/latest/cicd/gitops/understanding-openshift-gitops.html)
