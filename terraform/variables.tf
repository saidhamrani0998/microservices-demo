
variable "aws_region" {
  type = string
  description = "AWS region"
}

variable "env" {
  type = string
  description = "project environment"
}

variable "project_name" {
  type = string
  description = "to be filled later"
}

# variable "vpc_name" {
#   type = string
#   description = "name of the VPC to be created in AWS"
# }
#
# variable "master_node" {
#   type = string
#   description = "name of the k8s master node"
# }
#
# variable "worker_node_a" {
#   type = string
#   description = "name of the 1st k8s worker node"
# }
#
# variable "worker_node_b" {
#   type = string
#   description = "name of the 2nd k8s worker node"
# }
#
# variable "zone_a" {
#   type = string
#   description = "availability zone A"
# }
#
# variable "zone_b" {
#   type = string
#   description = "availability zone b"
# }
