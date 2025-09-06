variable "instance_type" {
  type = string
}

variable "instance_count" {
  type = number
  default = 2
}

variable "enviroment_name" {
  type = string
}

variable "cidr_for_vpc" {
  type = string
}

variable "cidr_for_private_subnet" {
  type = string
}

variable "cidr_for_public_subnet" {
  type = string
}

variable "availability_zone" {
  type = string
}

variable "cidr_for_route_table" {
  type = string
}

variable "cidr_for_security_group" {
  type = string
}

variable "ports" {
  type = list(number)
  default = [80,22]
}

variable "public_ip" {
    type = bool
    default = true
}


#########################################################

#variable "common_variables" {
#    type = object (
#        {
#            instance_type              = string
#            instance_count             = number
#            enviroment_name            = string
#            cidr_for_vpc               = string
#            cidr_for_private_subnet    = string
#            cidr_for_public_subnet     = string
#            cidr_for_route_table       = string
#            cidr_for_security_group    = string
#            public_ip                  = bool
#            ports                      = list(number)
#        }
#    )

#    default = {
#        instance_type              = ""
#        instance_count             = 2
#        enviroment_name            = ""
#        cidr_for_vpc               = ""
#        cidr_for_private_subnet    = ""
#        cidr_for_public_subnet     = ""
#        cidr_for_route_table       = ""
#        cidr_for_security_group    = ""
#        public_ip                  = true
#        ports                      = [80,22]
#    }
#}


