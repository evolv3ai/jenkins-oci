terraform {
  required_version = ">= 1.5"
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = ">= 5.0.0"
    }
  }
}

provider "oci" {}

variable "compartment_ocid" {}
variable "vcn_cidr" { default = "10.0.0.0/16" }
variable "subnet_cidr" { default = "10.0.1.0/24" }
variable "subnet_ocid" { default = null }
variable "image_ocid" {}
variable "shape" { default = "VM.Standard.E4.Flex" }
variable "ocpus" { default = 2 }
variable "memory_gbs" { default = 8 }
variable "ssh_public_key" {}

resource "oci_core_vcn" "this" {
  cidr_block     = var.vcn_cidr
  compartment_id = var.compartment_ocid
  display_name   = "jenkins-demo-vcn"
}

resource "oci_core_subnet" "this" {
  cidr_block        = var.subnet_cidr
  compartment_id    = var.compartment_ocid
  vcn_id            = oci_core_vcn.this.id
  display_name      = "jenkins-demo-subnet"
  prohibit_internet_ingress = false
  prohibit_public_ip_on_vnic = false
  route_table_id    = oci_core_vcn.this.default_route_table_id
  security_list_ids = [oci_core_vcn.this.default_security_list_id]
}

locals {
  subnet_id = var.subnet_ocid != null ? var.subnet_ocid : oci_core_subnet.this.id
}

resource "oci_core_instance" "jenkins_demo" {
  availability_domain = data.oci_identity_availability_domain.ad.name
  compartment_id      = var.compartment_ocid
  display_name        = "jenkins-demo"
  shape               = var.shape

  shape_config {
    ocpus         = var.ocpus
    memory_in_gbs = var.memory_gbs
  }

  create_vnic_details {
    subnet_id        = local.subnet_id
    assign_public_ip = true
  }

  source_details {
    source_type = "image"
    source_id   = var.image_ocid
  }

  metadata = {
    ssh_authorized_keys = var.ssh_public_key
  }
}

data "oci_identity_availability_domain" "ad" {
  compartment_id = var.compartment_ocid
  ad_number      = 1
}

output "instance_public_ip" {
  value = oci_core_instance.jenkins_demo.public_ip
}
