# ============================================================
# EBS MODULE - main.tf
# Elastic Block Store Volume
# ============================================================

# ----------------------------
# EBS Volume
# ----------------------------
resource "aws_ebs_volume" "main" {
  availability_zone = var.availability_zone
  size              = var.volume_size
  type              = var.volume_type
  encrypted         = true

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-ebs-volume"
  })
}

# ----------------------------
# Attach EBS to EC2 Instance
# ----------------------------
resource "aws_volume_attachment" "main" {
  device_name = "/dev/xvdf"
  volume_id   = aws_ebs_volume.main.id
  instance_id = var.bastion_instance_id
}