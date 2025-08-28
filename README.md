# TF-AZ-CREATE-BACKEND

Terraform must store state about your managed infrastructure and configuration. This state is used by Terraform to map real world resources to your configuration, keep track of metadata, and to improve performance for large infrastructures. This file contains sensitive data.

For every subscription where resources are managed with Terraform, we need to create a backend to store the tfstate file.
[Terraform backend documentation](https://developer.hashicorp.com/terraform/language/backend)

## 1. Login to Azure and create a service principal

Authenticate to Azure and select the target subscription:
```
az login
```

[Create a service principal](https://learn.microsoft.com/en-us/azure/developer/terraform/authenticate-to-azure-with-service-principle?tabs=bash#create-a-service-principal) for the target subscription: 
```
az ad sp create-for-rbac --name <service_principal_name> --role Contributor --scopes /subscriptions/<subscription_id>
```

Note: The output from creating the service principal includes sensitive credentials. Be sure that you don't include these credentials in your code or check the credentials into your source control (save them in Keeper). 

[Save the service principal credentials as environment variables](https://learn.microsoft.com/en-us/azure/developer/terraform/authenticate-to-azure-with-service-principle?tabs=bash#specify-service-principal-credentials-in-environment-variables):
```
export ARM_SUBSCRIPTION_ID="<azure_subscription_id>"
export ARM_TENANT_ID="<azure_subscription_tenant_id>"
export ARM_CLIENT_ID="<service_principal_appid>"
export ARM_CLIENT_SECRET="<service_principal_password>"
```

## 2. Create Azure Blob Storage with Terraform
```
terraform init
terraform validate
terraform apply
```

Save the outputs to configure the backend in other Terraform projects:
- storage_account_name
- storage_container_name

## 3. Assign "Storage Blob Data Owner" role to service principal

The service principal needs access to Azure Blob Storage to manage the tfstate file, run the following command:
```
az role assignment create --assignee 281c3839-40b3-4590-aa24-854543b95702 \
    --role "Storage Blob Data Owner" \      
    --scope "/subscriptions/7b0eb6d4-b321-4dd9-a19d-dd154f60ab1a/resourceGroups/tfstate/providers/Microsoft.Storage/storageAccounts/tfstatejnz6k"
```