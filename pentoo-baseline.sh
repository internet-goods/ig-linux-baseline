#!/bin/bash
#bash ./gentoo-openrc.sh
sed -i 's/config_eth0="null"/config_eth0="dhcp"/' /etc/conf.d/net
rc-update add net.eth0 default
rc-service sshd start
rc-update add sshd
rc-service iptables start
rc-update add iptables 
rc-service ip6tables start
rc-update add ip6tables
rc-update add sendmail
rc-service rngd start
rc-update add rngd
rc-update add thermald
rc-service thermald start
rc-update add lm_sensors
rc-service lm_sensors start
rc-update add sensord
rc-service sensord start
rc-update add mdraid boot
rc-update -v show
rc-status
bash ./gentoo-localtime.sh
#echo [main] > /etc/NetworkManager/NetworkManager.conf
#echo plugins=keyfile >> /etc/NetworkManager/NetworkManager.conf
#echo hostname-mode=none >> /etc/NetworkManager/NetworkManager.conf
cp ./gentoo-rules-save /var/lib/iptables/rules-save
#TODO ipv6 version of this
cp ./issue /etc/issue

cp audit.rules /etc/audit
sed -i 's/no/yes/g' /etc/audit/plugins.d/syslog.conf
/etc/init.d/auditd restart
rc-update-add auditd


echo "MACs -*sha1*,umac-64*,umac-128@openssh.com,hmac-sha2-256,hmac-sha2-512" > /etc/ssh/sshd_config.d/ig-pentoo-ssh.conf
echo "KexAlgorithms -curve*,*sha2-nist*,diffie-hellman*" >> /etc/ssh/sshd_config.d/ig-pentoo-ssh.conf
echo "HostKeyAlgorithms -ecdsa-sha2-nistp256" >> /etc/ssh/sshd_config.d/ig-pentoo-ssh.conf
echo "LogLevel VERBOSE" >> /etc/ssh/sshd_config.d/ig-pentoo-ssh.conf
echo "ClientAliveCountMax 2" >> /etc/ssh/sshd_config.d/ig-pentoo-ssh.conf
echo "MaxAuthTries 3" >> /etc/ssh/sshd_config.d/ig-pentoo-ssh.conf
echo "MaxSessions 2" >> /etc/ssh/sshd_config.d/ig-pentoo-ssh.conf
echo "TCPKeepAlive NO" >> /etc/ssh/sshd_config.d/ig-pentoo-ssh.conf
echo "AllowAgentForwarding NO" >> /etc/ssh/sshd_config.d/ig-pentoo-ssh.conf


/etc/init.d/sshd restart
#for normal non-full pentoo
#daemons to configure
emerge mdadm
emerge mail-mta/sendmail
#echo net-analyzer/suricata ~amd64 >> /etc/portage/package.accept_keywords
echo net-libs/libhtp ~amd64 >> /etc/portage/package.accept_keywords
echo sec-keys/openpgp-keys-oisf >> /etc/portage/package.accept_keywords
#emerge net-analyzer/suricata
emerge app-antivirus/clamav
emerge sys-process/audit
emerge net-proxy/privoxy
#rc-service privoxy start
#rc-update add privoxy
emerge logrotate
emerge sys-apps/smartmontools
rc-service smartd start
rc-update add smartd
rc-service smartd start
emerge --config dev-db/postgresql:15
emerge sys-apps/haveged
rc-service haveged start
rc-update add haveged
emerge sys-apps/rng-tools
emerge app-admin/sysstat
emerge app-admin/gkrellm
emerge app-admin/ccze
emerge app-misc/screen
emerge net-wireless/iw
emerge app-benchmarks/bonnie
emerge app-benchmarks/bonnie++
mount /boot
emerge sys-firmware/intel-microcode
emerge sys-kernel/installkernel
emerge sys-apps/baobab
echo app-forensics/lynis ~amd64 >> /etc/portage/package.accept_keywords
emerge app-forensics/lynis
#apps to run
#dd has status=progress now emerge dclfdd
emerge terminator
emerge media-gfx/gimp
#preinstalled now emerge media-gfx/geeqie
emerge app-crypt/steghide
emerge app-misc/binwalk
emerge net-analyzer/arp-scan
emerge net-analyzer/dirsearch
emerge net-analyzer/ffuf
emerge net-analyzer/masscan
emerge net-analyzer/testssl
emerge net-analyzer/xsstrike
emerge net-analyzer/iftop
emerge net-analyzer/multimon-ng
emerge net-analyzer/metasploit
emerge net-wireless/uhd
emerge net-wireless/airgeddon
echo dev-libs/libnl ~amd64 >> /etc/portage/package.accept_keywords
sed -i 's/opencl/opencl utils/g' /etc/portage/make.conf
emerge opencl
emerge opencl-headers
emerge clinfo
emerge net-wireless/wavemon
echo net-wireless/horst ~amd64 >> /etc/portage/package.accept_keywords
emerge net-wireless/horst
emerge net-wireless/eaphammer
emerge net-wireless/urh
emerge net-wireless/rfcat
emerge sys-apps/hwinfo
emerge media-video/mpv
emerge media-tv/v4l-utils
emerge media-sound/audacity
#emerge  --autounmask-write --autounmask media-sound/supercollider
echo media-sound/supercollider ~amd64 >> /etc/portage/package.accept_keywords
#emerge supercollider
emerge libheif
emerge app-arch/bzip2
emerge lshw
emerge app-misc/mc
emerge net-mail/swaks
#emerge =dev-lang/python-2*
emerge dev-python/pip
emerge dev-python/notebook
emerge dev-python/jq
emerge dev-python/selenium
emerge dev-python/requests
emerge dev-embedded/sdcc
emerge net-firewall/ipset
emerge net-irc/irssi
emerge dev-python/csvkit
emerge app-admin/keepassxc
emerge app-office/libreoffice-bin
emerge net-p2p/transmission
emerge net-im/pidgin
emerge net-im/signal-desktop-bin
emerge net-im/discord
emerge www-client/firefox-bin
echo "*/* google-chrome" > /etc/portage/package.license
echo www-client/google-chrome-unstable ~amd64 >> /etc/portage/package.accept_keywords
emerge www-client/google-chrome-unstable 
emerge mail-client/thunderbird-bin
emerge mail-client/alpine
emerge media-video/cheese
emerge app-exploits/routersploit
emerge app-forensics/yara
emerge app-forensics/bulk_extractor
emerge app-forensics/zsteg
emerge app-forensics/eagleeye
emerge dev-util/strace
#unstable packages segfault or wont install
#emerge net-wireless/btscanner
emerge sys-apps/inxi
emerge net-wireless/blue_hydra
emerge net-wireless/dump1090
emerge net-wireless/gr-osmosdr
emerge net-wireless/gr-rds
emerge net-wireless/gqrx-scanner
emerge net-wireless/mdk
emerge app-text/xpdf
emerge games-roguelike/nethack
echo "dev-util/nvidia-cuda-toolkit NVIDIA-CUDA" >> /etc/portage/package.license
echo "dev-util/nvidia-cuda-toolkit ~amd64" >> /etc/portage/package.accept_keywords
echo "=sys-devel/gcc-14.4.9999 **" >> /etc/portage/package.accept_keywords
echo "=sys-devel/gcc-14.4.9999" >> /etc/portage/package.unmask
#sed remove gcc mask /var/db/repos/pentoo/profiles/pentoo/base/package.mask
emerge dev-util/nvidia-cuda-toolkit
emerge app-containers/docker
emerge app-containers/docker-compose
emerge app-containers/docker-cli
emerge app-emulation/libvirt
emerge app-emulation/virt-manager
emerge app-emulation/virtualbox
emerge sci-misc/boinc
emerge sysbench

cp /usr/share/zoneinfo/America/Chicago /etc/localtime
echo "options cfg80211 ieee80211_regdom=US" >/etc/conf.d/wireless-regdom
