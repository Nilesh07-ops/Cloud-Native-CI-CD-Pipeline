module "eks" {
  source          = "terraform-aws-modules/eks/aws"
  cluster_name    = "devops-eks-cluster"
  cluster_version = "1.27"

  subnets = ["subnet-xxxx", "subnet-yyyy"]
  vpc_id  = "vpc-xxxx"

  node_groups = {
    devops_nodes = {
      desired_capacity = 2
      max_capacity     = 2
      min_capacity     = 1

      instance_types = ["t3.medium"]
    }
  }
}