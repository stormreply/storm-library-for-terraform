data "aws_iam_policy_document" "github_oidc_trust_policy" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]
    principals {
      type        = "Federated"
      identifiers = ["arn:aws:iam::${local.account_id}:oidc-provider/token.actions.githubusercontent.com"]
    }
    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }
    condition {
      test     = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values = concat(
        # classic subject claim: repo:<owner>/<repo>:...
        ["repo:${var.oidc_principal}/*"],
        # immutable subject claim (default for newer repositories): repo:<owner>@<owner_id>/<repo>@<repo_id>:...
        var.oidc_principal_id != "" ? ["repo:${var.oidc_principal}@${var.oidc_principal_id}/*"] : []
      )
    }
  }
}
