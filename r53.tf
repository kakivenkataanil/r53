resource "aws_route53_zone" "garuda" {
  name = local.domain_name

  tags = {
    Environment = "Dev"
  }
}

resource "aws_route53_record" "garuda-ns" {
  count   = length(var.instance_name)
  zone_id = aws_route53_zone.garuda.zone_id
  name    = var.instance_name[count.index] == "frontend" ? local.domain_name : "${var.instance_name[count.index]}.${local.domain_name}"
  type    = "A"
  ttl     = "1"
  records = var.instance_name[count.index] == "frontend" ? "${[aws_instance.garuda[count.index].public_ip]}" : "${[aws_instance.garuda[count.index].private_ip]}"
}