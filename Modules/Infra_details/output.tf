output "ec2_pri_state" {
    value = [for i in aws_instance.myec2_pri : i.instance_state]
}

output "ec2_pri_id" {
    value = [for i in aws_instance.myec2_pri : i.id]
}

output "ec2_private_ip" {
    value = [for i in aws_instance.myec2_pri : i.private_ip]
}

output "ec2_pub_state" {
    value = [for i in aws_instance.myec2_pub : i.instance_state]
}

output "ec2_pub_id" {
    value = [for i in aws_instance.myec2_pub : i.id]
}

output "ec2_public_ip" {
    value = [for i in aws_instance.myec2_pub : i.public_ip]
}