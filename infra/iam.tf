resource "aws_iam_user" "eso" {
  name = "lab2-external-secrets"
}

resource "aws_iam_access_key" "eso" {
  user = aws_iam_user.eso.name
}

data "aws_iam_policy_document" "eso" {
  statement {
    actions = [
      "secretsmanager:GetSecretValue",
      "secretsmanager:DescribeSecret",
    ]
    resources = [
      "arn:aws:secretsmanager:${var.region}:${data.aws_caller_identity.current.account_id}:secret:${var.secret_name}",
    ]
  }

  statement {
    actions = [
      "kms:Decrypt",
      "kms:DescribeKey",
    ]
    resources = [aws_kms_key.orders.arn]
    condition {
      test     = "StringEquals"
      variable = "kms:ViaService"
      values   = ["rds.${var.region}.amazonaws.com"]
    }
  }
}

resource "aws_iam_user_policy" "eso" {
  name   = "lab2-external-secrets"
  user   = aws_iam_user.eso.name
  policy = data.aws_iam_policy_document.eso.json
}
