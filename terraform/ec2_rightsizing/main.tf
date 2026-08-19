terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

resource "aws_instance" "idle_demo" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t3.micro"
  tags = {
    Name             = "cost-opt-demo"
    CostOptimizer    = "true"
    OriginalType     = "m5.xlarge"
    OptimizationNote = "Downsized idle instance from fixture metrics"
  }
}
