terraform {
  required_providers {
    aws    = { source = "hashicorp/aws", version = "~> 5.0" }
    random = { source = "hashicorp/random", version = "~> 3.0" }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "random_id" "suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "lab" {
  bucket = "jenkins-lab-${random_id.suffix.hex}"
  tags = {
    Name    = "jenkins-lab"
    Managed = "terraform"
  }
}

output "bucket_name" {
  value = aws_s3_bucket.lab.bucket
}
