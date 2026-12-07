# zabbix scripts
## prep
sudo chown -R zabbix:zabbix /etc/zabbix/scripts  
sudo chmod 740 /etc/zabbix/scripts/*.sh  
sudo chmod 640 /etc/zabbix/scripts/ssl_https.txt  
## test check
### we expect a JSON response containing a list of hosts
sudo -u zabbix /etc/zabbix/scripts/disc_ssl_https.sh
### awaiting the number of days for which the SSL is valid
sudo -u zabbix /etc/zabbix/scripts/check_ssl_https.sh mail.local
