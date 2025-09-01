output "key_pair_name" {
  value = aws_key_pair.dockerkey.key_name
}

output "Public-ip" {
  value = aws_instance.dev-server.public_ip

}
