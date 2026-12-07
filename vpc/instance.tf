provider "aws" {
  region = "ap-northeast-2"
}

resource "aws_instance" "web" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  subnet_id = module.vpc.public_subnets[0]

  vpc_security_group_ids = [ aws_security_group.allow_ssh.id ]

  key_name = aws_key_pair.mykey.key_name

  tags = {
    Name = "web"
  }
}

resource "aws_security_group" "allow_ssh" {
  name = "Allow ssh"
  description = "Allow SSH inbound traffic and all outbound traffic"
  vpc_id = module.vpc.vpc_id

  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "allow_ssh"
  }

}

resource "aws_key_pair" "mykey" {
  key_name = "mykey"
  public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCTYmExUfBJ/QB+swActQelWQzIEJhulzi44KtDa0cRv08RLFuCLgVnWoFow1Q/04MOkIGrSKAIdprx9Xm0+2a5fdL29aJRcgC92rBb2j5ke8rbF5Ie12WTo+hEXkFpPJwYKa1Za2H4obca4FN+DJqFyRU/wg0Mt0wZgyPtj1eg/Z8RbPap1U+VRuMeny1V/8SmfZeyWa5FVo6F8tWxIr+s/C7THp1g90Gmz65Ne0ksJI6esyS6NdxqxxSoieN5UZrbGFXlrzA1oEnza3gLhRiXrTyl1e13OnD/gsebAMQnVKXQKr/jI4E+79WrW7xLx/58aGvFtlkyTMuo5qH5Iijv"
}