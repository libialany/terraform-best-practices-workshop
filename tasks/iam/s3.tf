##################################################
# S3 bucket
##################################################
resource "aws_s3_bucket" "this" {
  # @todo: use a globally unique bucket name (lowercase only)
  bucket = "..."

  acl = "private"

  force_destroy = true

  tags = local.tags
}
