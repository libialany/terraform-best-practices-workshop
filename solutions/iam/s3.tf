##################################################
# S3 bucket
##################################################
resource "aws_s3_bucket" "this" {
  bucket = "${lower(local.name)}-bucket"

  acl = "private"

  force_destroy = true

  tags = local.tags
}
