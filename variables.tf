variable "resource_name" {
  type    = string
  default = "mattermost_tfc"
}
variable "resource_description" {
  type    = string
  default = "TFC-created resource for mattermost project, see github.com/the-technat/mattermost"
}

variable "volume_size" {
  type        = number
  default     = 50
  description = "Size of the storage volume in gigabytes"
}

variable "private_network_name" {
  type        = string
  default     = "private"
  description = "Name of a given private network to use for the created instance"
}

variable "os_image_name" {
  type    = string
  default = "Ubuntu Noble 24.04 (SWITCHengines)"
}

variable "instance_size" {
  type        = string
  default     = "m1.medium"
  description = "Size of the instance to create, depends on your openstack project"
}
