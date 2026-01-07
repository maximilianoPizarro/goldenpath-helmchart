# Skaffolder Setup in Red Hat Developer Hub

This guide explains how to import and configure this Skaffolder in Red Hat Developer Hub.

## 📋 Prerequisites

- Red Hat Developer Hub installed and running
- Administrator access to Developer Hub
- Permissions to create repositories in GitHub/GitLab
- ArgoCD (OpenShift GitOps) installed in the cluster

## 🔧 Configuration

### Option 1: Import from URL (Recommended)

1. **Make the repository accessible**: Ensure this repository is in an accessible location (GitHub, GitLab, etc.)

2. **Register in Developer Hub**:
   - Go to **Software Catalog** in Developer Hub
   - Click **"Create Component"**
   - Select **"Register Existing Component"**
   - Enter the repository URL: `https://github.com/your-org/goldenpath-helmchart`
   - Developer Hub will automatically detect the `skaffolder.yaml`

### Option 2: Manual Configuration in app-config.yaml

If you have access to the Developer Hub configuration file:

```yaml
# app-config.yaml
catalog:
  locations:
    - type: url
      target: https://github.com/your-org/goldenpath-helmchart/skaffolder.yaml
```

Then restart Developer Hub to load the configuration.

### Option 3: Use a Local Catalog

If Developer Hub is in the same cluster:

```yaml
catalog:
  locations:
    - type: url
      target: http://goldenpath-helmchart-service/skaffolder.yaml
```

## 🔐 Configure Permissions and Access

### 1. Configure Git Access (GitHub/GitLab)

Developer Hub needs permissions to create repositories. Configure an access token:

```yaml
# app-config.yaml
integrations:
  github:
    - host: github.com
      token: ${GITHUB_TOKEN}
  gitlab:
    - host: gitlab.com
      token: ${GITLAB_TOKEN}
```

### 2. Configure ArgoCD Access

For the `argocd:register-location` step to work:

```yaml
# app-config.yaml
argocd:
  appLocatorMethods:
    - type: 'config'
      instances:
        - name: main
          url: https://openshift-gitops-server-openshift-gitops.apps.example.com
          token: ${ARGOCD_TOKEN}
```

### 3. Configure Backend Permissions

Ensure the Developer Hub backend has permissions to:
- Create Git repositories
- Create Applications in ArgoCD
- Access OpenShift namespaces

## 🧪 Test the Skaffolder

1. **Go to Developer Hub** → **Software Catalog** → **Create Component**
2. **Select the template**: "OpenShift Helm Chart from Catalog"
3. **Complete the form**:
   - Application Name: `my-app-test`
   - Helm Chart: Select `n8n`
   - Namespace: `my-app-test`
   - Repository Base URL: `https://github.com/your-org`
   - Configure GitOps as needed
4. **Click "Create"**
5. **Verify**:
   - Two repositories are created: `my-app-test-helm` and `my-app-test-gitops`
   - Application is registered in ArgoCD
   - ArgoCD begins syncing

## 🔍 Verification

### Verify Created Repositories

```bash
# Verify that repos were created
gh repo list your-org | grep my-app-test
```

### Verify Application in ArgoCD

```bash
oc get application my-app-test -n openshift-gitops
```

### Verify Deployment

```bash
# View resources in the namespace
oc get all -n my-app-test

# View ArgoCD status
oc describe application my-app-test -n openshift-gitops
```

## 🐛 Troubleshooting

### Skaffolder Not Appearing

- Verify that `skaffolder.yaml` is in the repository root
- Verify that the URL is accessible from Developer Hub
- Check Developer Hub logs: `oc logs -f deployment/backstage -n developer-hub`

### Error Creating Repositories

- Verify that the Git token has write permissions
- Verify that the repository base URL is correct
- Check the scaffolder backend logs

### Error Registering in ArgoCD

- Verify that ArgoCD is accessible
- Verify that the ArgoCD token is valid
- Verify that the ArgoCD namespace exists

### Templates Not Processing Correctly

- Verify that files in `content/` use the correct Nunjucks syntax
- File names with `{{ values.xxx }}` must be correct
- Review Backstage Skaffolder documentation

## 📚 Resources

- [Red Hat Developer Hub Documentation](https://docs.redhat.com/en/documentation/red_hat_developer_hub/)
- [Backstage Skaffolder Documentation](https://backstage.io/docs/features/software-catalog/descriptor-format#specschemaskaffolder)
- [Backstage Template Syntax](https://backstage.io/docs/features/software-catalog/descriptor-format#templating)

## 🔄 Update the Skaffolder

When you make changes to the Skaffolder:

1. Commit and push changes to the repository
2. Developer Hub should detect changes automatically
3. If not, you can force a catalog reload from the UI
