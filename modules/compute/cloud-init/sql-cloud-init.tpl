#cloud-config
package_update: true
packages:
  - mssql-server
runcmd:
  - curl -sSL https://packages.microsoft.com/keys/microsoft.asc | sudo apt-key add -
  - curl -sSL https://packages.microsoft.com/config/ubuntu/22.04/mssql-server-2022.list | sudo tee /etc/apt/sources.list.d/mssql-server.list
  - apt-get update
  - ACCEPT_EULA=Y apt-get install -y mssql-server
  - systemctl enable mssql-server
  - systemctl start mssql-server
