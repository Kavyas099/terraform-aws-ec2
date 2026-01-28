variable "ami_id" {
default = "ami-09c813fb71547fc4f"

}

variable "sg_id" {
  #mandatory
}

variable "instance_type" {
  default = "t2.micro"

  validation {
condition = contains (["t1.small", "t2.small", "t3.small"], var.instance_type)
error_message="Valid values for instance type are: t1.small, t2.small, t3.small"
}
}
#optionao
variable "tags" {
  default = {}
}