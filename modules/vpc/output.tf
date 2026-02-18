output "vpc-id"{
    description="Id of vpc"
    value=aws_vpc.main.id
}

output "public_subnets"{
    description="public subnets ids"
    value = aws_subnet.public[*].id
}

output "private_subnets"{
    description="private subnets ids"
    value = aws_subnet.private[*].id
}
