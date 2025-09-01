// ec2 instance code
resource "aws_instance" "dev-server" {
  ami                    = "ami-0a232144cf20a27a5" # Amazon Linux (us-east-1)
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public1.id
  key_name               = aws_key_pair.dockerkey.key_name
  vpc_security_group_ids = [aws_security_group.docker_sg.id]
  // Bash scripts to install docker
  user_data              = file("setup.sh")
  
  tags = {
    Name = "DevOps-instance"
    env  = "Dev"
  }
}
