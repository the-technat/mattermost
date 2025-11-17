provider "openstack" {
  auth_url = "https://keystone.cloud.switch.ch:5000/v3"
  region   = "ZH"
  # OS_APPLICATION_CREDENTIAL_SECRET set via TFC
  # OS_APPLICATION_CREDENTIAL_ID set via TFC
}
