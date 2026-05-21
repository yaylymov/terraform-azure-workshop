# Initialising the consumer

```powershell
terraform init `
  -backend-config="resource_group_name=<rg-from-bootstrap>" `
  -backend-config="storage_account_name=<sa-from-bootstrap>" `
  -backend-config="container_name=tfstate" `
  -backend-config="key=tfws/dev.tfstate"
```
