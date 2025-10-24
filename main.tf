provider "aws" {
    region = "ap-south-1"
}

resource "aws_instance" "saba_instance" {
    ami = "ami-06fa3f12191aa3337"
    instance_type = "t3.micro"
    key_name = "saba-key"

    user_data=file("script.sh")

    tags = {
        Name: "webserver"
    }

    vpc_security_group_ids = [aws_security_group.saba_instance_sg.id]

    root_block_device {
      volume_size = 10
    }
}

resource "aws_security_group" "saba_instance_sg" {
    name = "Allow SSH and HTTP access"
    description = "saba_instance_sg"  

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        
    }

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}

output "instance_public_ip" {
    description = "The public IP address of the ec2"
    value = aws_instance.saba_instance.public_ip
}
output "instance_private_ip" {
    description = "The private IP address of the ec2"
    value = aws_instance.saba_instance.private_ip
  
}