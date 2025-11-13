output "instance_id" {
    description = "this is the id f this intance for output"
    value = aws_instance.myinstance.id
}

output "public_ip" {
    description = "this is the ip of this instance"
    value = aws_instance.myinstance.public_ip
}

output "private_ip" {
    description = "this is private ip"
    value = aws_instance.myinstance.private_ip
}

