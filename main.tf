provider "aws"{
region = "ap-south-1"
  
}

resource "aws_instance" "ec2" { 
    count = 2
    
   ami = "ami-06c475aada2079394"
   instance_type = "t3.micro"

   tags = {
     Name = "ec2-${count.index}"
   }

}
