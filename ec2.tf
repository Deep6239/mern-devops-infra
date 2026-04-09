resource "aws_instance" "jenkins" {
  ami = "ami-00ca570c1b6d79f36"
  instance_type = var.jenkins_instance_type
  subnet_id = aws_subnet.public.id
  iam_instance_profile = aws_iam_instance_profile.jenkins_instance_profile.name
  key_name = "example-key" # Replace with your actual key pair name
  associate_public_ip_address = true    
  vpc_security_group_ids = [aws_security_group.jenkins_sg.id]
    
    tags = {
        Name = "jenkins-server"
    }
}