terraform {
  required_version = ">= 1.5"
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = ">= 5.0.0"
    }
  }
}

provider "oci" {
  tenancy_ocid = var.tenancy_ocid
  user_ocid    = var.user_ocid
  fingerprint  = var.fingerprint
  region       = var.region
  private_key  = var.private_key_pem
}

variable "tenancy_ocid" {}
variable "user_ocid" {}
variable "fingerprint" {}
variable "region" {}
variable "private_key_pem" {}

variable "compartment_ocid" {}
variable "image_ocid" {}
variable "ssh_public_key" {}

module "vcn" {
  source           = "../../modules/vcn"
  compartment_ocid = var.compartment_ocid
  image_ocid       = var.image_ocid
  ssh_public_key   = var.ssh_public_key
}
