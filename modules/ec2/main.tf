resource "aws_launch_template" "app" {
  name_prefix   = "app-template"
  image_id      = "ami-02d26659fd82cf299"
  instance_type = "t3.micro"
  vpc_security_group_ids = [var.app_sg_id]

  user_data = base64encode(<<-EOF
    #!/bin/bash
    apt update -y
    apt install -y docker.io
    systemctl start docker
    systemctl enable docker

    docker run -d -p 80:80 nginx
    EOF
    )

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "app-server"
    }
  }
}

resource "aws_autoscaling_group" "app_asg" {
  desired_capacity = 2
  max_size         = 3
  min_size         = 2

  vpc_zone_identifier = var.private_subnet_ids

  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"
  }

  target_group_arns = [var.target_group_arn]

  health_check_type = "EC2"

  tag {
    key                 = "Name"
    value               = "app-instance"
    propagate_at_launch = true
  }
}