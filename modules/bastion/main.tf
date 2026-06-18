resource "aws_key_pair" "deployer" {
  key_name   = "terraform-key"
  public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCetLCnHRGR0qHMhEy1B76IWAnMuUQFu9cjmOutrLFuxPKHqj+oXMSZFy5t8VbMZ7u+G28vMCUknUk8uCvbjCDeVZkvHC+uyXC2TICxPdElxVhP+7JRrRlse13sz+2+VpEAubw7oZts8YD6ATf3imMdJuaRMqbApWTHVKdOVJ6rawgufJkx6dxDQwmIXmuagYXOtnmTgQg1KZTIvwDlKCleV/CkoLHuCYYq8J4lAjRGtDKvgWcMPAvfseLNzlsJfHqiiefagRycCDhc1LOZoFBLD4aEuXU1BuNctTuxKtuNXoJoTUgKAqFWn5mPQMgOYMoGYN2y3QOP5yYgGxMibbcleuCPhPWAkYXyUonr07Uvg5gUbs9OLTeKnfB1mVWr6W4B2oO1vW9gSB6z8kZ8AxAPsw+CkNeIWcAPbs09ed0mWiPqQLCBYn2hDYuWZJu8dAwgbHx475hPB4JSZwmDtn8D3TROpDoz9QIkjSOAhwNdxR1881zEhz7Pc/Se28Zgg9RKbGxPWAQeayUn7jJUyKxK1zrYp4s+f+g/Kdy+JjgewYU9TcXOreqfEw6uFWgOv5/tn9o5IC47IZHEzFbHL2MSw5UWjboB+9AvX9UYK8oqVcNdP5USArx0+Mu72tP7iVn83DeEDPMEK9xeSomhRfFKQ/mCL6n+YiuJ2c/1TflSBQ== jeeva@Asustuf-moni"
}

resource "aws_instance" "bastion" {
  ami                         = "ami-0f58b397bc5c1f2e8"
  instance_type               = "t3.micro"
  subnet_id                   = var.public_subnet_id
  vpc_security_group_ids      = [var.bastion_sg_id]
  associate_public_ip_address = true
  key_name                    = var.key_name

  tags = {
    Name = "bastion-host"
  }
}