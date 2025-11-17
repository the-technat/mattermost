data "openstack_images_image_v2" "ubuntu" {
  name        = var.os_image_name
  most_recent = true
}

data "openstack_networking_network_v2" "private" {
  name = var.private_network_name
}
