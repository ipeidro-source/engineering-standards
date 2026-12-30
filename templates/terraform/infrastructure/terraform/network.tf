data "aws_availability_zones" "available" {
  state = "available"
}

# Flow logs cost money and this network is still empty. Remove the next line and enable them when
# prod has something to protect.
#trivy:ignore:AWS-0178
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true

  tags = {
    Name      = "${local.name}-network"
    Component = "network"
  }
}

resource "aws_subnet" "private" {
  count = 2

  vpc_id            = aws_vpc.main.id
  cidr_block        = cidrsubnet(var.vpc_cidr, 4, count.index)
  availability_zone = data.aws_availability_zones.available.names[count.index]

  tags = {
    Name      = "${local.name}-network-private-${count.index + 1}"
    Component = "network"
  }
}
