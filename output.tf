output "alb_dns" {
  value = module.alb.alb_dns
}

output "autoscaling_group" {
  value = module.asg.asg_name
}