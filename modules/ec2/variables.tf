variable "ami" {}
variable "instance_type" {}

variable "subnets" {
  type = list(string)
}

variable "target_group_arn" {}
variable "vpc_id" {}
variable "alb_sg" {}