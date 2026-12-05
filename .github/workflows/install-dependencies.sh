
echo "Updating packages..."
sudo apt update

echo "Installing Chrony..."
sudo apt install -y chrony

echo "Enabling and starting Chrony..."
sudo systemctl enable --now chrony

echo "Checking service status..."
sudo systemctl status chrony --no-pager

echo "Checking time synchronization..."
chronyc tracking

echo "NTP installation completed!"