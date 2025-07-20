resource "null_resource" "install_grafana" {
  provisioner "remote-exec" {
    connection {
      type        = "ssh"
      user        = "ubuntu"
      host        = "52.208.134.245"
      private_key = file("~/Downloads/pfa-management-key.pem")
    }

    inline = [
      "echo '[1/7] Updating packages...'",
      "sudo apt update -y",
      "sudo apt install -y wget gnupg2 software-properties-common",

      "echo '[2/7] Adding Grafana APT repo (non-interactive)...'",
      "echo 'deb https://packages.grafana.com/oss/deb stable main' | sudo tee /etc/apt/sources.list.d/grafana.list",

      "echo '[3/7] Adding Grafana GPG key...'",
      "wget -q -O - https://packages.grafana.com/gpg.key | sudo apt-key add -",

      "echo '[4/7] Installing Grafana...'",
      "sudo apt update -y",
      "sudo apt install -y grafana",

      "echo '[5/7] Enabling and starting Grafana service...'",
      "sudo systemctl daemon-reexec",
      "sudo systemctl enable grafana-server",
      "sudo systemctl start grafana-server",

      "echo '[6/7] Grafana installation complete!'"
    ]
  }

  triggers = {
    always_run = timestamp()
  }
}
