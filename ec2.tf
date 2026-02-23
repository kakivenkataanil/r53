resource "aws_instance" "garuda" {
  count                  = length(var.instance_name)
  ami                    = data.aws_ami.devops_practice.id
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
  instance_type          = var.instance_name[count.index] == "mysql" ? "t3.small" : var.instance_type

  tags = merge(
    var.common_tags,
    {
      Name = var.instance_name[count.index]
    }
  )
}

