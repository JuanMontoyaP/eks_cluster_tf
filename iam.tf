data "aws_iam_policy_document" "cluster_assume_policy" {
  statement {
    principals {
      type = "Service"
      identifiers = ["eks.amazonaws.com"]
    }

    actions = [
      "sts:AssumeRole",
      "sts:TagSession"
    ]
  }
}

module "cluster_role" {
  source = "git::https://github.com/JuanMontoyaP/tf_modules.git//iam_role"

  role_name = "${local.project}_cluster_role"

  assume_role_policy = data.aws_iam_policy_document.cluster_assume_policy.json

  policy_attachments = {
    eks_policy = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
  }
}
