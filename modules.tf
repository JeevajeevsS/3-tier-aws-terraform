module "vpc" {
  source = "./Modules/AWS/vpc"   

  project_name         = var.project_name
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "alb" {
  source = "./Modules/AWS/alb"

  project_name      = var.project_name
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  environment       = var.environment

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "asg" {
  source = "./Modules/AWS/asg"

  project_name          = var.project_name
  vpc_id                = module.vpc.vpc_id
  private_subnet_ids    = module.vpc.private_subnet_ids
  target_group_arn      = module.alb.target_group_arn
  alb_security_group_id = module.alb.alb_security_group_id
  environment           = var.environment

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "rds" {
  source = "./Modules/AWS/rds"

  project_name          = var.project_name
  vpc_id                = module.vpc.vpc_id
  private_subnet_ids    = module.vpc.private_subnet_ids
  asg_security_group_id = module.asg.asg_security_group_id
  environment           = var.environment
  db_password           = "Joker1223" # ← CHANGE THIS

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "s3" {
  source = "./Modules/AWS/s3"

  project_name       = var.project_name
  environment        = var.environment
    bucket_name        = "terraform-dev-bucket-jeeva-2026-terraform-project" # ← ADD THIS (must be unique)
  versioning_enabled = true
  force_destroy      = true

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "iam" {
  source = "./Modules/AWS/iam"

  project_name  = var.project_name
  environment   = var.environment
  s3_bucket_arn = module.s3.bucket_arn

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "lambda" {
  source = "./Modules/AWS/lambda"

  project_name    = var.project_name
  environment     = var.environment
  lambda_role_arn = module.iam.lambda_role_arn
  s3_bucket_name  = module.s3.bucket_name

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "sns" {
  source = "./Modules/AWS/sns"

  project_name       = var.project_name
  environment        = var.environment
  email_subscription = "iphonejeevas1223@gmail.com" # ← CHANGE THIS to your email

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "sqs" {
  source = "./Modules/AWS/sqs"

  project_name  = var.project_name
  environment   = var.environment
  sns_topic_arn = module.sns.sns_topic_arn

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "route53" {
  source = "./Modules/AWS/route53"

  project_name = var.project_name
  environment  = var.environment
  domain_name  = "myapp.com" # ← CHANGE THIS to your domain
  alb_dns_name = module.alb.alb_dns_name
  alb_zone_id  = module.alb.alb_zone_id

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "ec2" {
  source = "./Modules/AWS/ec2"

  project_name              = var.project_name
  environment               = var.environment
  vpc_id                    = module.vpc.vpc_id
  public_subnet_ids         = module.vpc.public_subnet_ids
  ec2_instance_profile_name = module.iam.ec2_instance_profile_name

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "ebs" {
  source = "./Modules/AWS/ebs"

  project_name        = var.project_name
  environment         = var.environment
  bastion_instance_id = module.ec2.bastion_instance_id
  availability_zone   = "ap-south-1a"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "efs" {
  source = "./Modules/AWS/efs"

  project_name          = var.project_name
  environment           = var.environment
  vpc_id                = module.vpc.vpc_id
  private_subnet_ids    = module.vpc.private_subnet_ids
  asg_security_group_id = module.asg.asg_security_group_id

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "elastic_beanstalk" {
  source = "./Modules/AWS/elastic-beanstalk"

  project_name              = var.project_name
  environment               = var.environment
  vpc_id                    = module.vpc.vpc_id
  public_subnet_ids         = module.vpc.public_subnet_ids
  private_subnet_ids        = module.vpc.private_subnet_ids
  ec2_instance_profile_name = module.iam.ec2_instance_profile_name

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}