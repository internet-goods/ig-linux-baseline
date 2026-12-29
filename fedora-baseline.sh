dnf -y install sysstat
dnf -y install rkhunter
dnf -y install pdftk
dnf -y install certbot
dnf -y install postfix dovecot 
dnf -y install httpd mod_ssl
dnf -y install mariadb-server
systemctl enable mysql
systemctl start mysql
#dnf -y install ipset
dnf -y install logwatch
dnf -y install fail2ban
dnf -y install nextcloud nextcloud-httpd nextcloud-mysql
dnf -y install htop
dmf -y install sysstat
#dnf -y install psacct
#dnf -y install audit
dnf -y install clamav
dnf -y install opendkim
dnf -y install coturn
systemctl enable coturn
systemctl start coturn
#dnf -y install tigervnc vncserver
#dnf -y install jre
dnf -y install yara
dnf -y install iotop
dnf -y install iftop
dnf -y install lm_sensors
yes|sensor-detect
dnf -y install hddtemp
#dnf -y install smartmontools
dnf -y install screen
dnf -y install alpine
dnf -y install nmap
dnf -y install lynis
dnf -y install git
dnf -y install pocl clinfo hashcat
dnf -y imstall vim
dnf -y install python3-pip uv
dnf swap nano-default-editor vim-default-editor
dnf -y install rtl-sdr
dnf -y install php-pecl-apcu php-pecl-redis redis
dnf -y install rng-tools #rngd[1477]: [rtlsdr]: Initialized
sed -i 's/ -x rtlsdr//g' /etc/sysconfig/rngd
systemctl enable --now rngd
firewall-cmd --permanent --add-service=http
firewall-cmd --permanent --add-service=https
firewall-cmd --permanent --add-service=smtp
firewall-cmd --permanent --add-service=smtps
firewall-cmd --permanent --add-service=imaps
firewall-cmd --set-log-denied=all
firewall-cmd --reload
dnf install kernel-devel-matched kernel-headers
# dnf install https://developer.download.nvidia.com/compute/nvidia-driver/<driver-version>/local_installers/nvidia-driver-local-repo-<distribution>-<driver-version>-1.0-1.<arch>.rpm
dnf install \
  https://download1.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm \
  https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm
dnf install nvidia-open
#dnf -y install icewm
bash cron-baseline.sh
bash modprobe-baseline.sh
bash sshd-baseline.sh
bash sysctl-baseline.sh
bash systemctl-baseline.sh
cp .vimrc /root
cp issue /etc/issue
cp issue.net /etc/issue.net
echo "* hard core 0" > /etc/security/limits.d/ig-baseline.conf
echo "* soft core 0" >> /etc/security/limits.d/ig-baseline.conf
sed -i 's/UMASK\t\t022/UMASK\t\t027/g' /etc/login.defs
echo "PASS_MIN_DAYS 1" >> /etc/login.defs
echo "install dccp /bin/true" >>  /etc/modprobe.d/ig-baseline.conf
echo "install sctp /bin/true" >>  /etc/modprobe.d/ig-baseline.conf
echo "install rds /bin/true" >>  /etc/modprobe.d/ig-baseline.conf
echo "install tipc /bin/true" >>  /etc/modprobe.d/ig-baseline.conf
echo "install firewire-ohci /bin/true" >>  /etc/modprobe.d/ig-baseline.conf
echo "install firewire-sbp2 /bin/true" >>  /etc/modprobe.d/ig-baseline.conf
