resource "aws_launch_template" "lt" {
  name = "ha-launch-template"

  image_id               = var.ami
  instance_type          = var.instance_type
  vpc_security_group_ids = [var.ec2_sg]

  user_data = filebase64("${path.module}/userdata.sh")
}

resource "aws_autoscaling_group" "asg" {
  name                      = "ha-asg"
  min_size                  = 2
  max_size                  = 4
  desired_capacity          = 2
  vpc_zone_identifier       = var.private_subnets
  health_check_grace_period = 30

  launch_template {
    id      = aws_launch_template.lt.id
    version = "$Latest"
  }

  target_group_arns = [var.target_group_arn]
}