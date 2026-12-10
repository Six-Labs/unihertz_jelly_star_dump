#!system/bin/sh
#Add iptables rules needed by vendor
iptables -w -t filter -F oem_in;
iptables -w -t filter -X oem_in;
iptables -w -t filter -N oem_in;
iptables -w -t filter -A INPUT -j oem_in;

ip6tables -w -t filter -F oem_in;
ip6tables -w -t filter -X oem_in;
ip6tables -w -t filter -N oem_in;
ip6tables -w -t filter -A INPUT -j oem_in;

iptables -w -t filter -F oem_cta_mobile;
iptables -w -t filter -X oem_cta_mobile;
iptables -w -t filter -N oem_cta_mobile;
iptables -w -t filter -A  oem_out -o ppp+ -j oem_cta_mobile;
iptables -w -t filter -A  oem_out -o ccmni+ -j oem_cta_mobile;
iptables -w -t filter -A  oem_out -o ccemni+ -j oem_cta_mobile;
iptables -w -t filter -A  oem_out -o usb+ -j oem_cta_mobile;
iptables -w -t filter -A  oem_out -o cc2mni+ -j oem_cta_mobile;

ip6tables -w -t filter -F oem_cta_mobile;
ip6tables -w -t filter -X oem_cta_mobile;
ip6tables -w -t filter -N oem_cta_mobile;
ip6tables -w -t filter -A  oem_out -o ppp+ -j oem_cta_mobile;
ip6tables -w -t filter -A  oem_out -o ccmni+ -j oem_cta_mobile;
ip6tables -w -t filter -A  oem_out -o ccemni+ -j oem_cta_mobile;
ip6tables -w -t filter -A  oem_out -o usb+ -j oem_cta_mobile;
ip6tables -w -t filter -A  oem_out -o cc2mni+ -j oem_cta_mobile;

iptables -w -t filter -F oem_cta_all;
iptables -w -t filter -X oem_cta_all;
iptables -w -t filter -N oem_cta_all;
iptables -w -t filter -A oem_out -j oem_cta_all;

ip6tables -w -t filter -F oem_cta_all;
ip6tables -w -t filter -X oem_cta_all;
ip6tables -w -t filter -N oem_cta_all;
ip6tables -w -t filter -A oem_out -j oem_cta_all;

iptables -w -t filter -F oem_data;
iptables -w -t filter -X oem_data;
iptables -w -t filter -N oem_data;
iptables -w -t filter -A  oem_out -j oem_data;

ip6tables -w -t filter -F oem_data;
ip6tables -w -t filter -X oem_data;
ip6tables -w -t filter -N oem_data;
ip6tables -w -t filter -A oem_out -j oem_data;

iptables -w -t filter -F oem_priou;
iptables -w -t filter -X oem_priou;
iptables -w -t filter -N oem_priou;
iptables -w -t filter -A oem_data -j oem_priou;

ip6tables -w -t filter -F oem_priou;
ip6tables -w -t filter -X oem_priou;
ip6tables -w -t filter -N oem_priou;
ip6tables -w -t filter -A oem_data -j oem_priou;

iptables -w -t filter -F oem_priot;
iptables -w -t filter -X oem_priot;
iptables -w -t filter -N oem_priot;
iptables -w -t filter -A oem_data -j oem_priot ;

ip6tables -w -t filter -F oem_priot;
ip6tables -w -t filter -X oem_priot;
ip6tables -w -t filter -N oem_priot;
ip6tables -w -t filter -A oem_data -j oem_priot ;

# agold linyuan start: AguiNetworkManager
iptables -w -t filter -D OUTPUT -j oem_agui_out;
iptables -w -t filter -F oem_agui_out;
iptables -w -t filter -X oem_agui_out;
iptables -w -t filter -N oem_agui_out;
iptables -w -t filter -A OUTPUT -j oem_agui_out ;

ip6tables -w -t filter -D OUTPUT -j oem_agui_out;
ip6tables -w -t filter -F oem_agui_out;
ip6tables -w -t filter -X oem_agui_out;
ip6tables -w -t filter -N oem_agui_out;
ip6tables -w -t filter -A OUTPUT -j oem_agui_out ;

iptables -w -t filter -F oem_agui_mobile;
iptables -w -t filter -X oem_agui_mobile;
iptables -w -t filter -N oem_agui_mobile;
iptables -w -t filter -A oem_agui_out -o ppp+ -j oem_agui_mobile;
iptables -w -t filter -A oem_agui_out -o ccmni+ -j oem_agui_mobile;
iptables -w -t filter -A oem_agui_out -o ccemni+ -j oem_agui_mobile;
iptables -w -t filter -A oem_agui_out -o usb+ -j oem_agui_mobile;
iptables -w -t filter -A oem_agui_out -o cc2mni+ -j oem_agui_mobile;

ip6tables -w -t filter -F oem_agui_mobile;
ip6tables -w -t filter -X oem_agui_mobile;
ip6tables -w -t filter -N oem_agui_mobile;
ip6tables -w -t filter -A oem_agui_out -o ppp+ -j oem_agui_mobile;
ip6tables -w -t filter -A oem_agui_out -o ccmni+ -j oem_agui_mobile;
ip6tables -w -t filter -A oem_agui_out -o ccemni+ -j oem_agui_mobile;
ip6tables -w -t filter -A oem_agui_out -o usb+ -j oem_agui_mobile;
ip6tables -w -t filter -A oem_agui_out -o cc2mni+ -j oem_agui_mobile;

iptables -w -t filter -F oem_agui_wifi;
iptables -w -t filter -X oem_agui_wifi;
iptables -w -t filter -N oem_agui_wifi;
iptables -w -t filter -A oem_agui_out -o wlan+ -j oem_agui_wifi;

ip6tables -w -t filter -F oem_agui_wifi;
ip6tables -w -t filter -X oem_agui_wifi;
ip6tables -w -t filter -N oem_agui_wifi;
ip6tables -w -t filter -A oem_agui_out -o wlan+ -j oem_agui_wifi;
# agold end

# agold linyuan start: AguiStudentModel
iptables -w -t filter -F oem_web_blacklist;
iptables -w -t filter -X oem_web_blacklist;
iptables -w -t filter -N oem_web_blacklist;
iptables -w -t filter -A OUTPUT -j oem_web_blacklist;
ip6tables -w -t filter -F oem_web_blacklist;
ip6tables -w -t filter -X oem_web_blacklist;
ip6tables -w -t filter -N oem_web_blacklist;
ip6tables -w -t filter -A OUTPUT -j oem_web_blacklist;
# agold end
