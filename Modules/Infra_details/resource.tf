data "aws_ami" "ubuntu_2204" {
    most_recent = true
    owners = ["099720109477"]

    filter {
        name = "name"
        values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server*"]
    }

    filter {
        name = "virtualization-type"
        values = ["hvm"]
    }
}

#############################

resource "aws_vpc" "myvpc" {
    cidr_block = var.cidr_for_vpc
    tags = {
        Name = "${var.enviroment_name}-VPC"
    }
}

resource "aws_subnet" "private" {
    vpc_id = aws_vpc.myvpc.id
    cidr_block = var.cidr_for_private_subnet
    availability_zone = var.availability_zone
    map_public_ip_on_launch = false
    tags = {
        Name = "${var.enviroment_name}-Private-Subnet"
    }
}

resource "aws_subnet" "public" {
    vpc_id = aws_vpc.myvpc.id
    cidr_block = var.cidr_for_public_subnet
    availability_zone = var.availability_zone
    map_public_ip_on_launch = var.public_ip
    tags = {
        Name = "${var.enviroment_name}-Public-Subnet"
    }
}

#############################

resource "aws_internet_gateway" "my_igw" {
    vpc_id = aws_vpc.myvpc.id
    tags = {
        Name = "${var.enviroment_name}-LB"
    }
}

resource "aws_route_table" "public" {
    vpc_id = aws_vpc.myvpc.id
    route {
        cidr_block = var.cidr_for_route_table
        gateway_id = aws_internet_gateway.my_igw.id
    }
    tags = {
        Name = "${var.enviroment_name}-Public-Route"
    }
}

resource "aws_route_table_association" "public" {
    subnet_id = aws_subnet.public.id
    route_table_id = aws_route_table.public.id
}

###############################

resource "aws_eip" "nat_eip" {
    tags = {
        Name = "${var.enviroment_name}-Nat-EIP"
    }
}

resource "aws_nat_gateway" "nat_gw" {
    allocation_id = aws_eip.nat_eip.id
    subnet_id = aws_subnet.public.id
    tags = {
        Name = "${var.enviroment_name}-Nat-GW"
    }
}

resource "aws_route_table" "private" {
    vpc_id = aws_vpc.myvpc.id
    route {
        cidr_block = var.cidr_for_route_table
        nat_gateway_id = aws_nat_gateway.nat_gw.id
    }
    tags = {
        Name = "${var.enviroment_name}-Private-Route"
    }
}

resource "aws_route_table_association" "private" {
    subnet_id = aws_subnet.private.id
    route_table_id = aws_route_table.private.id
}

##################################

resource "aws_security_group" "mysg" {
    vpc_id = aws_vpc.myvpc.id
    description = "Allow Inbound and Outbound Traffic"
    dynamic ingress {
        for_each = var.ports
        content {
            from_port = ingress.value
            to_port = ingress.value
            protocol = "tcp"
            cidr_blocks = [var.cidr_for_security_group]
        }
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = -1
        cidr_blocks = [var.cidr_for_security_group]
    }

    tags = {
        Name = "${var.enviroment_name}-Security_Group"
    }
}

#####################################

resource "aws_key_pair" "mykey" {
    key_name = "mykey"
    public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDYcrh7UbxlTH9OePJCOYh0NsNPQeSiOSC0hyJ/KEna48VDsP6xPPaDHe0fDih4+7UWKvKeW1hA6reLPFK39t8kgSDbeZCgXgG5+TAgMUKhEONYEUbJspDsidNO0gWQD1khVB/2a352cXWC39LXWxn8plOCFFjdWfOcDZFTbzXeWM8RGdhNuDKrB/vny7NU2UCWGxO4lVy0efu/Yv9Z/j8Uud7sqxWrhuvX8k05c7Q4t+CQiMbWiCvcRfVFJbj4ErYQM7/UVMkkckvAbzD6ycPuVJw/XB/YJsGIKqgD7ctrhKmuRtyywEvceiEOBTbDegHGIqkVNDxe4WyLIRB7vHGMRCBY/MUVFsFjnfpi0y2YU9ZYY6vP6FjWgE3g59YM68EVyKlFv91ZPGYGFehxLBIZwfrhioxhRLFlwVkPpc33G6NpGkgeEzrlY/x3v0BKUNuuCEgKWwPOpLYXUrVbJEkpSw2HESXGgiuHKOjHSRfcW7qzNZtBX/647iGWJwReDbc= shaan@terraform"

}

####################################

resource "aws_instance" "myec2_pri"{
    ami = data.aws_ami.ubuntu_2204.id
    instance_type = var.instance_type
    subnet_id = aws_subnet.private.id
    count = var.instance_count
    tags = {
        Name = "${var.enviroment_name}-Private-Instance-${count.index}"
    }
}

resource "aws_instance" "myec2_pub"{
    ami = data.aws_ami.ubuntu_2204.id
    instance_type = var.instance_type
    subnet_id = aws_subnet.public.id
    count = var.instance_count
    tags = {
        Name = "${var.enviroment_name}-Public-Instance-${count.index}"
    }
}