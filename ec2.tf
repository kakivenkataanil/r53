resource "aws_instance" "garuda" {
  count                  = length(var.instance_name)
  ami                    = var.ami_id
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
  instance_type          = var.instance_type

  tags = merge(
    var.common_tags,
    {
      Name = var.instance_name[count.index]
    }
  )
}

