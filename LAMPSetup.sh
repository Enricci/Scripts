set -e

echo "==INSTALLING LAMP STACK=="

# Update package list
sudo apt update -y && apt upgrade -y

# Install Apache
echo "Apache Installing.."
sudo apt install -y apache2
systemctl enable apache2
systemctl start apache2

# INstall MySQL
apt install -y mysql-server
systemctl enable mysql
systemctl start mysql
mysql -e "ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'Passw0rd123'; FLUSH PRIVILEGES"

# Install PHP
echo "PHP Installing.."
sudo apt install -y php libapache2-mod-php php-mysql

# Install CheckMK
wget https://download.checkmk.com/checkmk/2.4.0p18/check-mk-cloud-2.4.0p18_0.noble_amd64.deb
sudo apt install ./check-mk-cloud-2.4.0p18_0.noble_amd64.deb -y

systemctl restart apache2
echo "LAMP Stack Installed Successfully!"