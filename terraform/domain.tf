# data "aws_route53_zone" "rittik" {
#   name         = "rittik.shop"
#   private_zone = false
# }
# resource "aws_route53_record" "banking_app" {
#   zone_id = data.aws_route53_zone.rittik.zone_id
#   name    = "banking.rittik.shop"
#   type    = "A"
#   ttl     = 300
#   records = ["3.86.23.65"]
# }

