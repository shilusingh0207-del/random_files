resource "aws_efs_file_system" "pulp" {
  creation_token   = "${var.efs_name}-${var.name}"
  encrypted        = "true"
  performance_mode = "maxIO"

  tags = merge(
    var.tags,
    {
      "Name" = "${var.efs_name}-${var.name}"
    }
  )
}

resource "aws_efs_mount_target" "pulp" {
  count = length(var.aws_private_subnet)

  file_system_id  = aws_efs_file_system.pulp.id
  subnet_id       = var.aws_private_subnet[count.index].id
  security_groups = [module.security_group.aap_sg_id]
}

resource "vault_generic_secret" "efs_dns_name" {
  path      = "secrets/aap-platform-2.6/hub_efs"
  data_json = jsonencode({ efs_dns_name = aws_efs_file_system.pulp.dns_name })

}


resource "aws_efs_access_point" "automation_hub" {
  file_system_id = aws_efs_file_system.pulp.id

  posix_user {
    uid = 1004
    gid = 4
  }

  root_directory {
    path = "/automation-hub"

    creation_info {
      owner_uid   = 1004
      owner_gid   = 4
      permissions = "0755"
    }
  }
}
