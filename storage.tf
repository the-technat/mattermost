resource "openstack_blockstorage_volume_v3" "mattermost_docker_volumes" {
  name        = var.resource_name
  description = var.resource_description
  size        = var.volume_size
}

resource "openstack_objectstorage_container_v1" "mattermost_backup" {
  name          = var.resource_name
  force_destroy = true # triggers cascading delete of all objects
}
