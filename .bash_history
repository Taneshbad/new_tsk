ls
clear
sudo apt update
sudo apt install nginx
systemctl status nginx
sudo mkdir -p /var/www/myapp
echo "<h1>Welcome to my console</h1>" | sudo tee /var/www/myapp/index.html
cd /var/www/myapp/
la
ls
sudo nano index.html
cd
sudo chown -R www-data:www-data /var/www/myapp
sudo chmod -R 755 /var/www/myapp
sudo nano /etc/nginx/sites-available/default 
sudo nginx -t
sudo systemctl restart nginx
sudo systemctl reload nginx
curl -I http://myapp.local
sudo nano /etc/nginx/sites-available/default 
sudo nginx -t
sudo systemctl restart nginx
sudo nano /etc/hosts
sudo nginx -t
sudo systemctl restart nginx
curl -kI https://65.1.109.138
curl -kI https://65.1.109.138/
curl -I https://65.1.109.138/
sudo nginx -t
sudo systemctl reload nginx
sudo nano /etc/nginx/sites-available/default 
sudo nginx -t
sudo systemctl reload nginx
ping https://65.1.109.138/
ping https://myapp.local
sudo systemctl restart nginx
sudo ss -tulpn | grep :443
sudo ss -tulpn | grep :80
curl -I http://myapp.local
sudo mkdir -p /etc/nginx/ssl
sudo openssl req -x509 -nodes -days 365 -newkey rsa:\2048 \ -keyout /etc/nginx/ssl/nginx-selfsigned.key \ -out /etc/nginx/ssl/nginx-selfsigned.crt
sudo nano /etc/nginx/sites-available/default 
sudo nginx -t
sudo openssl req -x509 -nodes -days 365 -newkey rsa:2048   -keyout /etc/nginx/ssl/nginx-selfsigned.key   -out /etc/nginx/ssl/nginx-selfsigned.crt
sudo nginx -t
sudo systemctl restart nginx
curl -I http://myapp.local
curl -kI http://myapp.local
sudo adduser webadmin
sudo usermod -aG sudo webadmin
su - webadmin
