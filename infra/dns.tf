data "aws_route53_zone" "existing_zone" {
  name         = "${var.zone_name}."
  private_zone = false
}

resource "aws_route53_record" "web" {
  zone_id = data.aws_route53_zone.existing_zone.zone_id
  name    = "web.${var.zone_name}"
  type    = "A"
  ttl     = 300
  records = [aws_instance.web_server.public_ip]
}

resource "aws_route53_record" "app" {
  zone_id = data.aws_route53_zone.existing_zone.zone_id
  name    = "app.${var.zone_name}"
  type    = "A"
  ttl     = 300
  records = [aws_instance.app.public_ip]
}

output "web_fqdn" {
  description = "FQDN for web server."
  value       = aws_route53_record.web.fqdn
}

output "app_fqdn" {
  description = "FQDN for app server."
  value       = aws_route53_record.app.fqdn
}
