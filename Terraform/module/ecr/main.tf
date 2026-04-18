resource "aws_ecr_repository" "ecr_image_repository" {
  name                 = "my_app_ecr"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }
}