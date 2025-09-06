variable "my_variables" {
    type = object (
        {
            ins_type = map(string)
            ins_count = number
            env_name = map(string)
            vpc_cidr = map(string)
            private_subnet_cidr = map(string)
            public_subnet_cidr = map(string)
            av_zone = map(string)
            route_cidr = string
            security_group_cidr = string
            sg_ports = list(number)
        }
    )

    default = {
        ins_type = {
            "dev" = "t2.nano"
            "test" = "t2.small"
            "prod" = "t2.micro"
        }

        ins_count = 2

        env_name = {
            "dev" = "Dev"
            "test" = "Test"
            "prod" = "Prod"
        }

        vpc_cidr = {
            "dev" = "10.0.0.0/16"
            "test" = "11.0.0.0/16"
            "prod" = "12.0.0.0/16"
        }

        private_subnet_cidr = {
            "dev" = "10.0.1.0/24"
            "test" = "11.0.1.0/24"
            "prod" = "12.0.1.0/24"
        }

        public_subnet_cidr = {
            "dev" = "10.0.2.0/24"
            "test" = "11.0.2.0/24"
            "prod" = "12.0.2.0/24"
        }

        av_zone = {
            "dev" = "us-east-1a"
            "test" = "us-west-1a"
            "prod" = "ap-south-1a"
        }

        route_cidr = "0.0.0.0/0"

        security_group_cidr = "0.0.0.0/0"

        sg_ports = [80,8080,22,443]
    }
}
