chmod +x /etc/rc.d/rc.local
echo "iptables -I INPUT -i bond0 -d 255.255.255.255 -s 0.0.0.0 -p udp --dport 67 --sport 68 -j DROP" >> /etc/rc.d/rc.local
dnf -y install epel-release 
dnf -y install lsb_release
#monitoring
dnf -y install htop sysstat iotop smartmontools lsof hddtemp mcelog psacct usbutils iftop
#inxi needs lm_sensors
#lm_sensors has been removed
#yes|sensors-detect
#dnf -y install bluez rtl-sdr hcxtools
dnf -y install lynis openscap openscap-utils scap-security-guide
dnf -y install ntpsec
systemctl enable ntpdrpm -Uvh https://yum.oracle.com/repo/OracleLinux/OL9/appstream/x86_64/getPackage/fontawesome-fonts-4.7.0-13.el9.noarch.rpm
systemctl start ntpd
#systemctl enable bluetooth
#systemctl start bluetooth

sensors
systemctl enable smartd
systemctl start smartd
systemctl enable mcelog
systemctl start mcelog
#stuff that uses more cpu maybe dont turn on since SO is unstable
#systemctl enable psacct
#systemctl start psacct
#client apps
dnf -y install screen alpine lynx ccze
#dev
dnf -y install python3-pip
dnf -y install npm 
npm install elasticdump

dnf -y install make m4
dnf -y install sendmail
systemctl enable sendmail
systemctl start sendmail
dnf -y install mlocate
#hardening
echo "install dccp /bin/true" >> /etc/modprobe.d/securityonion-baseline.conf
echo "install sctp /bin/true" >> /etc/modprobe.d/securityonion-baseline.conf
echo "install rds /bin/true" >> /etc/modprobe.d/securityonion-baseline.conf
echo "install tipc /bin/true" >> /etc/modprobe.d/securityonion-baseline.conf
#harden login settings
sed -i 's/22/27/g' /etc/login.defs
echo "SHA_CRYPT_MIN_ROUNDS 800000" >> /etc/login.defs
echo "SHA_CRYPT_MAX_ROUNDS 900000" >> /etc/login.defs
echo "PASS_MIN_DAYS 1" >> /etc/login.defs
cp issue /etc/issue
cp issue /etc/issue.net
#harden ssh
echo "AllowTcpForwarding no" >> /etc/ssh/sshd_config.d/securityonion-baseline.conf
echo "ClientAliveCountMax 2" >> /etc/ssh/sshd_config.d/securityonion-baseline.conf
echo "LogLevel VERBOSE" > /etc/ssh/sshd_config.d/securityonion-baseline.conf
echo "MaxAuthTries 3" >> /etc/ssh/sshd_config.d/securityonion-baseline.conf
echo "MaxSessions 2" >> /etc/ssh/sshd_config.d/securityonion-baseline.conf
echo "TCPKeepAlive no" >> /etc/ssh/sshd_config.d/securityonion-baseline.conf
echo "AllowAgentForwarding no" >> /etc/ssh/sshd_config.d/securityonion-baseline.conf
#echo "Port 220" >> /etc/ssh/sshd_config.d/securityonion-baseline.conf
echo "X11Forwarding no" >> /etc/ssh/sshd_config.d/securityonion-baseline.conf
#limits
echo "* hard core 0" > /etc/security/limits.d/ig-baseline.conf
echo "* soft core 0" >> /etc/security/limits.d/ig-baseline.conf

#sysctl hardening
echo "dev.tty.ldisc.autoload = 0" > /etc/sysctl.d/securityonion-baseline.conf
echo "fs.protected_fifos = 2" >> /etc/sysctl.d/securityonion-baseline.conf
echo "fs.protected_regular = 2" >> /etc/sysctl.d/securityonion-baseline.conf
echo "fs.suid_dumpable = 0" >> /etc/sysctl.d/securityonion-baseline.conf
echo "kernel.dmesg_restrict = 1" >> /etc/sysctl.d/securityonion-baseline.conf
echo "kernel.kptr_restrict = 1" >> /etc/sysctl.d/securityonion-baseline.conf
echo "kernel.perf_event_paranoid = 3" >> /etc/sysctl.d/securityonion-baseline.conf
echo "kernel.sysrq = 0" >> /etc/sysctl.d/securityonion-baseline.conf
echo "kernel.yama.ptrace_scope=3" >> /etc/sysctl.d/securityonion-baseline.conf

#so tuning for 32g machine
#sed -i 's/812m/2048m/g' /opt/so/saltstack/default/salt/redis/defaults.yaml
#elasticsearch
#sed -i 's/10753m/14336/g' /opt/so/saltstack/local/pilar/minions/securityonion_standalone.sls
#logstash
#sed -i 's/1000m/4000m/g' /opt/so/saltstack/local/pilar/minions/securityonion_standalone.sls 
#2 cores
#sed -i "s/lb_procs: '1'/lb_procs: '2'/g" /opt/so/saltstack/local/pillar/minions/security_onion_standalone.sls
#sed -i "s/threads: '1'/threads: '2'/g" /opt/so/saltstack/local/pillar/minions/security_onion_standalone.sls
#disable steno until we stop running out of ram
echo "  steno:" >> /opt/so/saltstack/local/pillar/global/soc_global.sls
echo "    enabled: false" >> /opt/so/saltstack/local/pillar/global/soc_global.sls
so-firewall includehost syslog 192.168.0.0/16
so-firewall includehost fleet 192.168.0.0/16
so-firewall includehost beats_endpoint_ssl 192.168.0.0/16
so-firewall includehost elastic_agent_endpoint 192.168.0.0/16
so-elasticsearch-query _cluster/settings -d '{"persistent":{"ingest.geoip.downloader.enabled":true}}' -XPUT
#so-firewall-minion --role=SENSOR --ip=
#harden cron to pass lynis
chmod 600 /etc/crontab
chmod 700 /etc/cron.d
chmod 700 /etc/cron.daily
chmod 700 /etc/cron.hourly
chmod 700 /etc/cron.weekly
chmod 700 /etc/cron.monthly
chmod 600 /etc/cron.denyrpm -Uvh https://yum.oracle.com/repo/OracleLinux/OL9/appstream/x86_64/getPackage/fontawesome-fonts-4.7.0-13.el9.noarch.rpm

#disable networkmanagement of wifi for kismet
#plugins=keyfile,ifcfg-rh
sed -i "s/#plugins=keyfile,ifcfg-rh/plugins=keyfile/g" /etc/NetworkManager/NetworkManager.conf
echo "[keyfile]" >> /etc/NetworkManager/NetworkManager.conf
echo "unmanaged-devices=type:wifi" >> /etc/NetworkManager/NetworkManager.conf
service NetworkManager restart

#audit compliance
oscap info /usr/share/xml/scap/ssg/content/ssg-ol9-ds.xml 
mkdir $(date -I)
cd $(date -I)
 oscap xccdf eval \
 --profile xccdf_org.ssgproject.content_profile_pci-dss \
 --report xccdf_org.ssgproject.content_profile_pci-dss.html \
 /usr/share/xml/scap/ssg/content/ssg-ol9-ds.xml

oscap xccdf eval \
 --profile xccdf_org.ssgproject.content_profile_stig \
 --report xccdf_org.ssgproject.content_profile_stig.html \
 /usr/share/xml/scap/ssg/content/ssg-ol9-ds.xml

oscap xccdf eval --fetch-remote-resources \
--profile xccdf_org.ssgproject.content_profile_standard \
--report xccdf_org.ssgproject.content_profile_standard.html \
/usr/share/xml/scap/ssg/content/ssg-ol9-ds.xml
bash ../so-vulnscan.sh

#curl -s -L https://nvidia.github.io/libnvidia-container/stable/rpm/nvidia-container-toolkit.repo > /etc/yum.repos.d/nvidia-container-toolkit.repo
#dnf install -y nvidia-container-toolkit
#nvidia-ctk runtime configure --runtime=docker
#then restart docker

#changes to SALT config files
sed -i 's/Etc\/UTC/America\/Chicago/g' /opt/so/saltstack/default/salt/common/init.sls


#try to stop systemd running out of memory https://bugzilla.redhat.com/show_bug.cgi?id=1437114
echo "[Journal]" > /etc/systemd/journald.conf
echo Storage=volatile >> /etc/systemd/journald.conf
echo SystemMaxUse=8M >> /etc/systemd/journald.conf
echo SystemMaxFileSize=100K >> /etc/systemd/journald.conf
echo RuntimeMaxUse=3M >> /etc/systemd/journald.conf
echo RuntimeMaxFileSize=100K >> /etc/systemd/journald.conf
echo Audit=no >> /etc/systemd/journald.conf
sed -i  's/#Storage=external/Storage=none/g' coredump.conf
systemctl stop kdump.service
systemctl disable kdump.service
#https://stackoverflow.com/questions/15936616/import-index-a-json-file-into-elasticsearch
#git clone https://github.com/elasticsearch-dump/elasticsearch-dump
#tune down MTU for suricata
cd /etc/NetworkManager/system-connections
#find . -type f -exec sed -i 's/9000/4088/g' {} +
#driver changes reduced from 4088 to 1500 mtu greater than device maximumrpm -Uvh https://yum.oracle.com/repo/OracleLinux/OL9/appstream/x86_64/getPackage/fontawesome-fonts-4.7.0-13.el9.noarch.rpm
find . -type f -exec sed -i 's/9000/1500/g' {} +
mkdir /nsm/kismet
#docker run -d --rm -p 2501:2501 -it --privileged --net=sobridge --pid=host finchsec/kismet
mkdir /nsm/pihole
docker run -d --name ig-pihole --network=sobridge -p 53:53/tcp -p 53:53/udp -p 81:80/tcp -p 444:443/tcp -e TZ="America/Chicago" -e WEBPASSWORD="IGPIHOLE" -e FTLCONF_dns_listeningMode="all" -v /nsm/pihole/etc-pihole:/etc/pihole -v /nsm/pihole/etc-dnsmasq.d:/etc/dnsmasq.d --restart unless-stopped pihole/pihole:latest
#sudo nano /etc/pihole/custom.list
#192.168.1.10    nas.lan
#pihole restartdns
mkdir /nsm/misp
docker run -it --name ig-misp --network=sobridge --rm -v /nsm/misp:/var/lib/mysql harvarditsecurity/misp /init-db
docker run -it -d --name ig-misp --network=sobridge -p 446:443 -p 82:80 -p 3306:3306 -v /nsm/misp:/var/lib/mysql harvarditsecurity/misp
#mkdir /nsm/samba
#docker run -it --restart unless-stopped --name ig-samba -p 139:139/tcp -p 445:445/tcp -p 137:137/udp -p 138:138/udp -v /nsm/samba:/share -d dperson/samba -u "igsamba;password" -s "samba;/share;yes;no;yes;igsamba"
#mkdir /nsm/gpu
#curl -s -L https://nvidia.github.io/libnvidia-container/stable/rpm/nvidia-container-toolkit.repo > /etc/yum.repos.d/nvidia-container-toolkit.repo
#dnf install -y nvidia-container-toolkit
#nvidia-ctk runtime configure --runtime=docker
systemctl restart docker
#docker run --rm --runtime=nvidia --gpus all ubuntu nvidia-smi
echo add path.repo to /opt/so/saltstack/local/pillar/elasticsearch using gui
echo add repo dir to /opt/so/saltstack/local/pillar/docker/soc_docker.sls
docker inspect so-elasticsearch --format '{{range .Mounts}}{{println .Source " -> " .Destination}}{{end}}'
echo docker: 
echo    containers:
echo       so-elasticsearch:
echo            custom_bind_mounts:
echo                - /export:/export:rw
rpm -Uvh https://yum.oracle.com/repo/OracleLinux/OL9/appstream/x86_64/getPackage/fontawesome-fonts-4.7.0-13.el9.noarch.rpm
dnf -y install certbot
