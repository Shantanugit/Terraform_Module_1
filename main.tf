module "infra_us_east" {
    source = "./Modules/Infra_details"
    instance_type = var.my_variables.ins_type["dev"]
    instance_count = var.my_variables.ins_count
    enviroment_name = var.my_variables.env_name["dev"]
    cidr_for_vpc = var.my_variables.vpc_cidr["dev"]
    cidr_for_private_subnet = var.my_variables.private_subnet_cidr["dev"]
    cidr_for_public_subnet = var.my_variables.public_subnet_cidr["dev"]
    availability_zone = var.my_variables.av_zone["dev"]
    cidr_for_route_table = var.my_variables.route_cidr
    cidr_for_security_group = var.my_variables.security_group_cidr
    ports = var.my_variables.sg_ports
    providers = {
        aws = aws.us-east
    }
}

module "infra_us_west" {
    source = "./Modules/Infra_details"
    instance_type = var.my_variables.ins_type["test"]
    instance_count = var.my_variables.ins_count
    enviroment_name = var.my_variables.env_name["test"]
    cidr_for_vpc = var.my_variables.vpc_cidr["test"]
    cidr_for_private_subnet = var.my_variables.private_subnet_cidr["test"]
    cidr_for_public_subnet = var.my_variables.public_subnet_cidr["test"]
    availability_zone = var.my_variables.av_zone["test"]
    cidr_for_route_table = var.my_variables.route_cidr
    cidr_for_security_group = var.my_variables.security_group_cidr
    ports = var.my_variables.sg_ports
    providers = {
        aws = aws.us-west
    }
}

module "infra_ap_south" {
    source = "./Modules/Infra_details"
    instance_type = var.my_variables.ins_type["prod"]
    instance_count = var.my_variables.ins_count
    enviroment_name = var.my_variables.env_name["prod"]
    cidr_for_vpc = var.my_variables.vpc_cidr["prod"]
    cidr_for_private_subnet = var.my_variables.private_subnet_cidr["prod"]
    cidr_for_public_subnet = var.my_variables.public_subnet_cidr["prod"]
    availability_zone = var.my_variables.av_zone["prod"]
    cidr_for_route_table = var.my_variables.route_cidr
    cidr_for_security_group = var.my_variables.security_group_cidr
    ports = var.my_variables.sg_ports
    providers = {
        aws = aws.ap-south
    }
}