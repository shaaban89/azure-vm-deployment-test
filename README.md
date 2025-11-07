# Azure VM Deployment Test (Preview Mode)


This version validates Terraform and Ansible configurations without deploying any Azure resources.

## What It Does
- Terraform initializes and validates the configuration.
- Terraform plan runs for syntax checking (no Azure credentials needed).
- Ansible playbook runs a syntax check to verify correctness.


## How to Run
1. Push this repo to a **public GitHub repository**.
2. In **Azure DevOps**, create a new pipeline from this repo.
3. Run the pipeline — it will execute both stages successfully (no Azure account required).


## Expected Pipeline Stages
- **Terraform Validation:** checks Terraform syntax and generates a mock plan.
- **Ansible Syntax Check:** confirms Ansible playbook syntax.


## Notes
- No Azure login or resources are created.
- Safe to run multiple times.
- Use this mode when you do not have access to an Azure subscription.


## Outputs
Terraform validation results and Ansible syntax confirmation.
