provider "aws"{
region = "ap-south-1"
  
}

resource "aws_instance" "ec2" {
    count = 1
    
   ami = "ami-0b371e9137cb26847"
   instance_type = "t3.micro"

   tags = {
     Name = "ec2-${count.index}"
   }

}
