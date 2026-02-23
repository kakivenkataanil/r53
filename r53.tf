resource "aws_route53_zone" "garuda" {
  name = var.domain_name

  tags = {
    Environment = "Dev"
  }
}

resource "aws_route53_record" "garuda-ns" {
  count   = length(var.instance_name)
  zone_id = aws_route53_zone.garuda.zone_id
  name    = var.instance_name[count.index] == "frontend" ? var.domain_name : "${var.instance_name[count.index]}.${var.domain_name}"
  type    = "A"
  ttl     = "1"
  records = var.instance_name[count.index] == "frontend" ? "${[aws_instance.garuda[count.index].public_ip]}" : "${[aws_instance.garuda[count.index].private_ip]}"
}