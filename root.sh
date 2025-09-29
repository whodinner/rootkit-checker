set -euo pipefail #skip this if you just want to copy and paste and not run a .sh file

# Install tools
apt update
apt install -y chkrootkit rkhunter

# Run chkrootkit
chkrootkit

# Update rkhunter database for new potential threats
rkhunter --update

# Initialize rkhunter properties (only on a clean system)
rkhunter --propupd

# Run rkhunter check
rkhunter --check --sk
