# AWS Security Hub Migration: CIS 1.4 to CIS 5.0 + NIST 800-53

This Terraform project automates the migration of Security Hub configuration policies. 
It integrates NIST 800-53 and CIS 5.0 controls into a single, centrally managed structure.

## Deployment Strategy

### Phase 1: Automated Legacy Cleanup
Since this migration uses a **fresh state file**, Terraform is unaware of existing policies 
already in the AWS account.
* **Mechanism**: `null_resource` with `local-exec`.
* **Action**: Executes AWS CLI commands to force-delete the three legacy policies and 
  disable the CIS 1.4.0 standard.
* **Why**: Prevents "Resource Already Exists" errors and ensures a clean state for the 
  new policies.

### Phase 2: Standard Activation
* **Mechanism**: `aws_securityhub_standards_subscription`.
* **Action**: Enables the **CIS AWS Foundations Benchmark v5.0.0**.
* **Why**: Standards must be enabled before their specific controls can be configured 
  via policies.

### Phase 3: Configuration & Association
* **Mechanism**: `aws_securityhub_configuration_policy` and `aws_securityhub_configuration_policy_association`.
* **Action**: Defines the unified NIST/CIS 5.0 rule set and links them to the 
  Organization Root (Global) or specific Account IDs.
* **Why**: Association is the "enforcement" step that makes the rules active on 
  the target accounts.

## Execution Steps

1. **Initialize**:
   ```bash
   terraform init