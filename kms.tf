resource "aws_kms_key" "s3" {
  description             = "${var.project_name} S3 resumes key"
  deletion_window_in_days = 7
  enable_key_rotation     = true

  tags = {
    Name    = "${var.project_name}-s3-key"
    Project = "ResumePortal"
  }
}

resource "aws_kms_alias" "s3" {
  name          = "alias/${var.project_name}-s3-key-v2"
  target_key_id = aws_kms_key.s3.key_id
}

resource "aws_kms_key" "rds" {
  description             = "${var.project_name} RDS key"
  deletion_window_in_days = 7
  enable_key_rotation     = true

  tags = {
    Name    = "${var.project_name}-rds-key"
    Project = "ResumePortal"
  }
}

resource "aws_kms_alias" "rds" {
  name          = "alias/${var.project_name}-rds-key-v2"
  target_key_id = aws_kms_key.rds.key_id
}