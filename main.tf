# ==============================================================================
# PHASE 1: CLEANUP OF LEGACY CONFIGURATIONS
# ==============================================================================
# Because we are starting with a fresh state file, Terraform doesn't know 
# these legacy policies exist. We use a null_resource to force-delete 
# them via AWS CLI before Terraform attempts to create new ones.

resource "null_resource" "migration_cleanup" {
  provisioner "local-exec" {
    command = <<EOT
      # 1. Delete legacy configuration policies
      aws securityhub delete-configuration-policy --identifier sempra-aws-ccsedev-sechub-configuration-policy-01 || true
      aws securityhub delete-configuration-policy --identifier sempra-aws-ccsedev-sechub-configuration-policy-908027401009 || true
      aws securityhub delete-configuration-policy --identifier sempra-aws-ccsedev-sechub-configuration-policy-992382689954 || true
      
      # 2. Deactivate the legacy CIS 1.4.0 standard
      aws securityhub batch-disable-standards --standards-subscription-arns "arn:aws:securityhub:::ruleset/cis-aws-foundations-benchmark/v/1.4.0" || true
    EOT
  }
}

# ==============================================================================
# PHASE 2: ENABLE CIS 5.0 STANDARD
# ==============================================================================
# This resource activates the CIS AWS Foundations Benchmark v5.0.0.

resource "aws_securityhub_standards_subscription" "cis_5_0" {
  standards_arn = "arn:aws:securityhub:::ruleset/cis-aws-foundations-benchmark/v/5.0.0"
  
  # Wait for legacy cleanup to finish
  depends_on = [null_resource.migration_cleanup]
}

# ==============================================================================
# PHASE 3: RE-CREATE CONFIGURATION POLICIES
# ==============================================================================
# Defines the specific control sets for NIST 800-53 and CIS v5.0.

resource "aws_securityhub_configuration_policy" "policies" {
  for_each = var.policies

  name        = each.key
  description = "Migration Policy for CIS 5.0 and NIST 800-53"
  
  configuration_policy {
    service_enabled = true
    enabled_standard_arns = [
      "arn:aws:securityhub:::ruleset/cis-aws-foundations-benchmark/v/5.0.0"
    ]
    security_controls_configuration {
      enabled_control_identifiers  = each.value.enabled_controls
      disabled_control_identifiers = [] 
    }
  }

  # Ensure the standard is active before creating the policy
  depends_on = [aws_securityhub_standards_subscription.cis_5_0]
}

# ==============================================================================
# PHASE 3: POLICY ASSOCIATIONS
# ==============================================================================
# This links the "Rulebook" (Policy) to the "Target" (Accounts). [cite: 2, 5, 8]

resource "aws_securityhub_configuration_policy_association" "associations" {
  for_each = var.policies

  policy_id = aws_securityhub_configuration_policy.policies[each.key].id
  target_id = each.value.target_id 
}