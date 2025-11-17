resource "openstack_networking_floatingip_v2" "mattermost" {
  pool        = "public"
  description = var.resource_description
}

resource "openstack_networking_secgroup_v2" "mattermost" {
  name                 = var.resource_name
  description          = var.resource_description
  delete_default_rules = true
}

resource "openstack_networking_secgroup_rule_v2" "mattermost_egress_rule_v4" {
  direction         = "egress"
  ethertype         = "IPv4"
  security_group_id = openstack_networking_secgroup_v2.mattermost.id
}

resource "openstack_networking_secgroup_rule_v2" "mattermost_egress_rule_v6" {
  direction         = "egress"
  ethertype         = "IPv6"
  security_group_id = openstack_networking_secgroup_v2.mattermost.id
}

resource "openstack_networking_secgroup_rule_v2" "mattermost_ing_rule_ssh_v4" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.mattermost.id
}

resource "openstack_networking_secgroup_rule_v2" "mattermost_ing_rule_http_v4" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 80
  port_range_max    = 80
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.mattermost.id
}

resource "openstack_networking_secgroup_rule_v2" "mattermost_ing_rule_https_v4" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 443
  port_range_max    = 443
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.mattermost.id
}

resource "openstack_networking_secgroup_rule_v2" "mattermost_ing_rule_ssh_v6" {
  direction         = "ingress"
  ethertype         = "IPv6"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  remote_ip_prefix  = "::/0"
  security_group_id = openstack_networking_secgroup_v2.mattermost.id
}

resource "openstack_networking_secgroup_rule_v2" "mattermost_ing_rule_http_v6" {
  direction         = "ingress"
  ethertype         = "IPv6"
  protocol          = "tcp"
  port_range_min    = 80
  port_range_max    = 80
  remote_ip_prefix  = "::/0"
  security_group_id = openstack_networking_secgroup_v2.mattermost.id
}

resource "openstack_networking_secgroup_rule_v2" "mattermost_ing_rule_https_v6" {
  direction         = "ingress"
  ethertype         = "IPv6"
  protocol          = "tcp"
  port_range_min    = 443
  port_range_max    = 443
  remote_ip_prefix  = "::/0"
  security_group_id = openstack_networking_secgroup_v2.mattermost.id
}
