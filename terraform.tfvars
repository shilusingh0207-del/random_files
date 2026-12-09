account_id                     = "001306771134"
account_name                   = "nbs-shared-ansibleap-prod"
route53_private_zone_name_gway = "ansiblegateway.aws.nbscloud.co.uk"
kmaas_vault_addr               = "https://kmaas.nbs-kmaas-prod.aws.nbscloud.co.uk/"
target_vault_namespace         = ""
environment                    = "prod"
ami_id                         = "ami-0e0b957afa3404dc0"
skip_final_snapshot            = false

aap_config = {
  bastion = {
    auto_scaling_desired_capacity = 1
    auto_scaling_max_size         = 1
    auto_scaling_min_size         = 1
    instance_type                 = "t3.xlarge"
    instance_volume_size          = 100
    instance_volume_type          = "gp3"
  },
  gateway = {
    auto_scaling_desired_capacity = 2
    auto_scaling_max_size         = 2
    auto_scaling_min_size         = 2
    instance_type                 = "t3.xlarge"
    instance_volume_size          = 100
    instance_volume_type          = "gp3"
  },
  controller = {
    auto_scaling_desired_capacity = 4
    auto_scaling_max_size         = 4
    auto_scaling_min_size         = 4
    instance_type                 = "t3.xlarge"
    instance_volume_size          = 100
    instance_volume_type          = "gp3"
  },
  hub = {
    auto_scaling_desired_capacity = 4
    auto_scaling_max_size         = 4
    auto_scaling_min_size         = 4
    instance_type                 = "t3.xlarge"
    instance_volume_size          = 100
    instance_volume_type          = "gp3"
  },
  eda = {
    auto_scaling_desired_capacity = 2
    auto_scaling_max_size         = 2
    auto_scaling_min_size         = 2
    instance_type                 = "m5.xlarge"
    instance_volume_size          = 100
    instance_volume_type          = "gp3"
  },
  # autometrics = {
  #   auto_scaling_desired_capacity = 1
  #   auto_scaling_max_size         = 1
  #   auto_scaling_min_size         = 1
  #   instance_type                 = "t3.xlarge"
  #   instance_volume_size          = 100
  #   instance_volume_type          = "gp3"
  # }
}

rds_config = {
  allocated_storage  = 300
  ca_cert_identifier = "rds-ca-rsa2048-g1"
  engine             = "postgres"
  instance_class     = "db.m5d.large"
  iops               = 1500
  name               = "platform"
  storage_type       = "io1"
  version            = "17"
  # last_snapshot      = "arn:aws:rds:eu-west-2:001306771134:cluster-snapshot:aap-2-6-2-7-backup"
}

tags = {
  "application_service" = "Ansible_Automation_Platform_AWS"
  "application_id"      = "T3-spoke-nbs-shared-ansibleap-prod" // how to get it, should be numeric???
  "business_unit"       = "NBS10"                              //needs updating
  "confidentiality"     = "public"
  "cost_centre"         = "IT-Automation-ITA"
  "environment"         = "Prod"
  "product_code"        = "CA023"                           //needs updating
  "project_code"        = "A617016"                         //needs updating
  "support_team_owner"  = "LV3-Ansible-Automation-Platform" // LV3 group name
  "schedule"            = "BusinessHoursOn"
}
