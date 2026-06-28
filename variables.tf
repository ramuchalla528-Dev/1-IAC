#creating varibles for Network
variable "vpc_name" {
    description = "Name of VPC"
    type = string
  
}

#cresting varibles for sub-nets

variable "subnets" {
    description = "Name of the subnets to be created"
    type = list(object({
      name = string
      ip_cidr_range = string
      subnet_region = string

    }))
  
}

# Creating varibles for instnces Creations
variable "instances" {
    description = "enter the details of the vm"
    type = map(object({
      instance_type = string
      zone = string
      subnet = string
      disk_size = number
    }))
  
}

# user name for ssh keys stored in vm 

variable "vm_user" {
  description = "UserName to conect to GCE"
  type = string
  
}
variable "source_ranges" {
  type = list(string)
  
}


