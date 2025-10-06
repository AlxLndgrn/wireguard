# Public SSH key
variable "ssh_public_key" {
  sensitive = true
}

#Environment variables
variable "compartment_ocid" {
}

variable "tenancy_ocid" {
}

variable "user_ocid" {
}

variable "region" {
}

# Ubuntu
variable "instance_image_ocid" {
  default = "ocid1.image.oc1.eu-stockholm-1.aaaaaaaadulzjnjqv3asataknqp2qprwpuv2cg3qvyijrqxkpu5eur76mnca"
}
