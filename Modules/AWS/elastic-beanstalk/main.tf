# ============================================================
# ELASTIC BEANSTALK MODULE - main.tf
# Managed Application Deployment Platform
# ============================================================

# ----------------------------
# Elastic Beanstalk Application
# ----------------------------
resource "aws_elastic_beanstalk_application" "main" {
  name        = "${var.project_name}-app"
  description = "Elastic Beanstalk application for ${var.project_name}"

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-eb-app"
  })
}

# ----------------------------
# Elastic Beanstalk Environment
# ----------------------------
resource "aws_elastic_beanstalk_environment" "main" {
  name                = "${var.project_name}-eb-env"
  application         = aws_elastic_beanstalk_application.main.name
  solution_stack_name = var.solution_stack_name

  # ----------------------------
  # VPC Settings
  # ----------------------------
  setting {
    namespace = "aws:ec2:vpc"
    name      = "VPCId"
    value     = var.vpc_id
  }

  setting {
    namespace = "aws:ec2:vpc"
    name      = "Subnets"
    value     = join(",", var.private_subnet_ids)
  }

  setting {
    namespace = "aws:ec2:vpc"
    name      = "ELBSubnets"
    value     = join(",", var.public_subnet_ids)
  }

  # ----------------------------
  # Instance Settings
  # ----------------------------
  setting {
    namespace = "aws:autoscaling:launchconfiguration"
    name      = "InstanceType"
    value     = var.instance_type
  }

  setting {
    namespace = "aws:autoscaling:launchconfiguration"
    name      = "IamInstanceProfile"
    value     = var.ec2_instance_profile_name
  }

  # ----------------------------
  # Auto Scaling Settings
  # ----------------------------
  setting {
    namespace = "aws:autoscaling:asg"
    name      = "MinSize"
    value     = "1"
  }

  setting {
    namespace = "aws:autoscaling:asg"
    name      = "MaxSize"
    value     = "3"
  }

  # ----------------------------
  # Load Balancer Settings
  # ----------------------------
  setting {
    namespace = "aws:elasticbeanstalk:environment"
    name      = "EnvironmentType"
    value     = "LoadBalanced"
  }

  setting {
    namespace = "aws:elasticbeanstalk:environment"
    name      = "LoadBalancerType"
    value     = "application"
  }

  # ----------------------------
  # Health Check Settings
  # ----------------------------
  setting {
    namespace = "aws:elasticbeanstalk:application:environment"
    name      = "ENVIRONMENT"
    value     = var.environment
  }

  setting {
    namespace = "aws:elasticbeanstalk:application:environment"
    name      = "PROJECT_NAME"
    value     = var.project_name
  }

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-eb-env"
  })
}