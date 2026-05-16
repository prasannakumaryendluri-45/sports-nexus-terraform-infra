resource "aws_db_subnet_group" "db_subnets" {
  name       = "sports-nexus-db-subnet-group"
  subnet_ids = var.subnet_ids

  tags = {
    Name = "db-subnet-group"
  }
}

resource "aws_db_instance" "postgres" {
  engine         = "postgres"
  instance_class = "db.t3.micro"

  allocated_storage = 20
  db_name           = "sportsnexus"

  username = "dbadmin"
  password = "Admin12345!"

  skip_final_snapshot = true

  db_subnet_group_name   = aws_db_subnet_group.db_subnets.name
  vpc_security_group_ids = [var.sg_id]

  publicly_accessible = false
}
