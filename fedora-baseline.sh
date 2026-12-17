#dnf -y install tpm2-tools
dnf -y install certbot
dnf -y install postfix dovecot 
dnf -y install httpd mod_ssl
dnf -y install mariadb-server
#dnf -y install ipset
dnf -y install logwatch
dnf -y install fail2ban
dnf -y install nextcloud
dnf -y install htop
#dnf -y install psacct
#dnf -y install audit
dnf -y install clamav
dnf -y install opendkim
dnf -y install coturn
#dnf -y install tigervnc vncserver
#dnf -y install jre
dnf -y install yara
dnf -y install iotop
dnf -y install iftop
dnf -y install lm_sensors
dnf -y install hddtemp
#dnf -y install smartmontools
dnf -y install screen
dnf -y install alpine
#dnf -y install icewm
bash cron-baseline.sh
bash modprobe-baseline.sh
bash sshd-baseline.sh
bash sysctl-baseline.sh
bash systemctl-baseline.sh
cp .vimrc /root
cp issue /etc/issue
cp iosue.net /etc/issue.net
