data "aws_caller_identity" "current" {}

resource "aws_iam_policy" "rheinsafe_snowflake_s3" {
  name        = "rheinsafe-snowflake-s3-read-policy"
  description = "Read-only access to RheinSafe IoT telemetry data"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "s3:GetObject",
          "s3:GetObjectVersion"
        ]

        Resource = [
          "arn:aws:s3:::rheinsafe-iot-telemetry-data-lake/telemetry/hazard_alerts/*"
        ]
      },
      {
        Effect = "Allow"

        Action = [
          "s3:ListBucket",
          "s3:GetBucketLocation"
        ]

        Resource = [
          "arn:aws:s3:::rheinsafe-iot-telemetry-data-lake"
        ]

        Condition = {
          StringLike = {
            "s3:prefix" = [
              "telemetry/hazard_alerts/",
              "telemetry/hazard_alerts/*"
            ]
          }
        }
      }
    ]
  })
}

resource "aws_iam_role" "rheinsafe_snowflake_s3" {
  name = "rheinsafe-snowflake-s3-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
        }

        Action = "sts:AssumeRole"

        Condition = {
          StringEquals = {
            "sts:ExternalId" = "0000"
          }
        }
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "rheinsafe_snowflake_s3" {
  role       = aws_iam_role.rheinsafe_snowflake_s3.name
  policy_arn = aws_iam_policy.rheinsafe_snowflake_s3.arn
}
