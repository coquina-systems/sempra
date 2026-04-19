policies = {
  "sempra-aws-ccsedev-sechub-configuration-policy-01" = {
    target_id = "AWS_ORGANIZATION_ROOT_ID" # Replace with your Org Root ID [cite: 2]
    enabled_controls = [
      "APIGateway.4", "APIGateway.5", "Account.2", "AppSync.5", "AutoScaling.3", 
      "Autoscaling.5", "Backup.1", "CloudFront.1", "CloudFront.3", "CloudFront.6", 
      "CloudFront.9", "CloudFront.12", "CloudTrail.1", "CloudTrail.2", "CodeBuild.1", 
      "CodeBuild.2", "CodeBuild.3", "DMS.1", "DocumentDB.1", "DocumentDB.3", 
      "DynamoDB.3", "DynamoDB.6", "EC2.1", "EC2.2", "EC2.3", "EC2.7", "EC2.8", 
      "EC2.9", "EC2.13", "EC2.15", "EC2.18", "EC2.19", "EC2.23", "EC2.25", 
      "ECR.1", "ECS.2", "ECS.3", "ECS.4", "ECS.5", "ECS.8", "ECS.9", "EFS.1", 
      "EKS.1", "EKS.2", "ELB.16", "EMR.1", "EMR.2", "ES.1", "ES.2", "ES.3", 
      "ES.8", "ElastiCache.2", "ElastiCache.4", "ElastiCache.5", "ElastiCache.7", 
      "ElasticBeanstalk.2", "GuardDuty.1", "IAM.1", "IAM.9", "Kinesis.1", 
      "Lambda.1", "Lambda.2", "MSK.1", "Neptune.1", "Neptune.3", "Neptune.6", 
      "Opensearch.1", "Opensearch.2", "Opensearch.3", "Opensearch.7", "Opensearch.8", 
      "RDS.1", "RDS.2", "RDS.3", "RDS.4", "RDS.13", "RDS.27", "Redshift.1", 
      "Redshift.2", "Redshift.10", "Route53.2", "S3.1", "S3.2", "S3.3", "S3.6", 
      "S3.8", "SNS.1", "SQS.1", "SSM.2", "SSM.4", "SageMaker.1", "SageMaker.2", 
      "SageMaker.3"
    ]
  },
  "sempra-aws-ccsedev-sechub-configuration-policy-908027401009" = {
    target_id = "908027401009" # Applied ONLY on 908027401009 [cite: 5, 14]
    enabled_controls = [
      "APIGateway.4", "APIGateway.5", "Account.2", "AppSync.5", "AutoScaling.3", 
      "Autoscaling.5", "Backup.1", "CloudFront.1", "CloudFront.3", "CloudFront.6", 
      "CloudFront.9", "CloudFront.12", "CloudTrail.1", "CloudTrail.2", "CodeBuild.1", 
      "CodeBuild.2", "CodeBuild.3", "DMS.1", "DocumentDB.1", "DocumentDB.3", 
      "DynamoDB.3", "DynamoDB.6", "EC2.1", "EC2.2", "EC2.3", "EC2.7", "EC2.8", 
      "EC2.9", "EC2.13", "EC2.15", "EC2.18", "EC2.23", "EC2.25", "ECR.1", 
      "ECS.2", "ECS.3", "ECS.4", "ECS.5", "ECS.8", "ECS.9", "EFS.1", "EKS.1", 
      "EKS.2", "ELB.16", "EMR.1", "EMR.2", "ES.1", "ES.2", "ES.3", "ES.8", 
      "ElastiCache.2", "ElastiCache.4", "ElastiCache.5", "ElastiCache.7", 
      "ElasticBeanstalk.2", "GuardDuty.1", "IAM.1", "IAM.9", "Kinesis.1", 
      "Lambda.1", "Lambda.2", "MSK.1", "Neptune.1", "Neptune.3", "Neptune.6", 
      "Opensearch.1", "Opensearch.2", "Opensearch.3", "Opensearch.7", "Opensearch.8", 
      "RDS.1", "RDS.2", "RDS.3", "RDS.4", "RDS.13", "RDS.27", "Redshift.1", 
      "Redshift.2", "Redshift.10", "Route53.2", "S3.1", "S3.2", "S3.3", "S3.6", 
      "S3.8", "SNS.1", "SQS.1", "SSM.2", "SSM.4", "SageMaker.1", "SageMaker.2", 
      "SageMaker.3"
    ]
  },
  "sempra-aws-ccsedev-sechub-configuration-policy-992382689954" = {
    target_id = "992382689954" # Applied ONLY on 992382689954 [cite: 8, 17]
    enabled_controls = [
      "APIGateway.4", "APIGateway.5", "Account.2", "AppSync.5", "AutoScaling.3", 
      "Autoscaling.5", "Backup.1", "CloudFront.1", "CloudFront.3", "CloudFront.6", 
      "CloudFront.9", "CloudFront.12", "CloudTrail.1", "CloudTrail.2", "CodeBuild.1", 
      "CodeBuild.2", "CodeBuild.3", "DMS.1", "DocumentDB.1", "DocumentDB.3", 
      "DynamoDB.3", "DynamoDB.6", "EC2.1", "EC2.2", "EC2.3", "EC2.7", "EC2.8", 
      "EC2.9", "EC2.13", "EC2.15", "EC2.23", "EC2.25", "ECR.1", "ECS.2", 
      "ECS.3", "ECS.4", "ECS.5", "ECS.8", "ECS.9", "EFS.1", "EKS.1", "EKS.2", 
      "ELB.16", "EMR.1", "EMR.2", "ES.1", "ES.2", "ES.3", "ES.8", "ElastiCache.2", 
      "ElastiCache.4", "ElastiCache.5", "ElastiCache.7", "ElasticBeanstalk.2", 
      "GuardDuty.1", "IAM.1", "IAM.9", "Kinesis.1", "Lambda.1", "Lambda.2", 
      "MSK.1", "Neptune.1", "Neptune.3", "Neptune.6", "Opensearch.1", "Opensearch.2", 
      "Opensearch.3", "Opensearch.7", "Opensearch.8", "RDS.1", "RDS.2", "RDS.3", 
      "RDS.4", "RDS.13", "RDS.27", "Redshift.1", "Redshift.2", "Redshift.10", 
      "Route53.2", "S3.1", "S3.2", "S3.3", "S3.6", "S3.8", "SNS.1", "SQS.1", 
      "SSM.2", "SSM.4", "SageMaker.1", "SageMaker.2", "SageMaker.3"
    ]
  }
}