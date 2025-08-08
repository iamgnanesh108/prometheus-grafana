#!bin | bash

sudo apt-get update
sudo apt-get install -y software-properties-common
sudo add-apt-get-repository "deb https://packages.grafana.com/oss/deb stable main"
wget -q -O - https://packages.grafana.com/grafana.com/gpg.key | sudo apt-key add -
sudo apt-get update
sudo apt-get install grafana

sudo systemctl start grafana-server
sudo systemctl enable grafana-server

sudo apt-get install prometheus
sudo systemctl enable prometheus

sudo apt update
sudo apt install -y stress
