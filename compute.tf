resource "openstack_compute_instance_v2" "mattermost" {
  name            = var.resource_name
  image_id        = openstack_images_image_v2.ubuntu.id
  flavor_name       = var.instance_size
  security_groups = [openstack_networking_secgroup_v2.mattermost.id]
  user_data = file("${path.module}/cloud_init.yaml")

  network {
    name = openstack_networking_network_v2.private.name
  }

  network {
    name = "floating ip placeholder"
  }
}

resource "openstack_compute_volume_attach_v2" "mattermost_docker_volume_attach" {
  instance_id = openstack_compute_instance_v2.mattermost.id
  volume_id   = openstack_blockstorage_volume_v3.mattermost_docker_volumes.id
}

data "openstack_networking_port_v2" "public_access" {
  device_id  = openstack_compute_instance_v2.mattermost.id
  network_id = openstack_compute_instance_v2.mattermost.network.1.uuid
}

resource "openstack_networking_floatingip_associate_v2" "mattermost_ip_attach" {
  floating_ip = openstack_networking_floatingip_v2.mattermost.address
  port_id     = data.openstack_networking_port_v2.public_access.id
}
