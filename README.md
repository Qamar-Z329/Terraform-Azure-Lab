\# Terraform Azure Network Lab



This repository contains a modular, best-practice Terraform configuration to deploy a core Azure networking infrastructure in `germanywestcentral` using a remote Azure Storage backend.



\## Architecture \& Resources

\* \*\*Resource Group:\*\* `rg2026`

\* \*\*Virtual Network:\*\* `vnet2026` (`10.20.0.0/16`)

\* \*\*Subnets:\*\*

&#x20; \* `snetapp` (`10.20.1.0/24`) — App tier subnet

&#x20; \* `snetdata` (`10.20.2.0/24`) — Data tier subnet

\* \*\*Network Security Group:\*\* `nsg-app` (associated with `snetapp`, allows inbound HTTP on port `80`)



\## Project Structure

\* `version.tf` / `providers.tf` — Terraform and AzureRM provider configuration

\* `backend.tf` — Remote state configuration (Azure Storage)

\* `variables.tf` — Input variable declarations

\* `locals.tf` — Common resource tags

\* `main.tf` — Core Azure resources (RG, VNet, Subnets, NSG \& association)

\* `outputs.tf` — Key resource IDs and names

\* `.gitignore` — Excludes `.terraform/`, state files, and `\*.tfvars`



\## Usage



1\. Initialize the working directory:

&#x20;  ```powershell

&#x20;  terraform init

