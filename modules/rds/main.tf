resource "aws_db_subnet_group" "db_subnet_group" {
  name       = "app-db-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "app-db-subnet-group"
  }
}

resource "aws_db_instance" "mysql" {
  identifier             = "app-mysql-db"
  allocated_storage      = 20
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"

  username               = "admin"
  password               = "Password123!"

  db_subnet_group_name   = aws_db_subnet_group.db_subnet_group.name
  vpc_security_group_ids = [var.db_sg_id]

  publicly_accessible    = false
  skip_final_snapshot    = true

  tags = {
    Name = "app-mysql-db"
  }
}
