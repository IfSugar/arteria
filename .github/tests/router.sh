#!/bin/bash
# Arteria on a stand-in router.
#
# Runs arteria.sh with only Merlin's BusyBox commands on PATH (merlin-applets.txt), with [, printf
# and echo as separate programs like on the router, and stand-ins for nvram, wl, brctl and dbclient.
# The router has two radios, a NAS on its 2.5G port and one AiMesh node; the node is emulated too:
# the stand-in dbclient runs the script Arteria sends to nodes, against the node's own stand-in wl.
#
#  1. "sample" prints one valid sample: internet, ports, Wi-Fi clients, the node and its backhaul.
#  2. The page's request (service-event "start arteria") starts the sampler; it reads the node's
#     clients over the session, writes live.htm and names.htm, and stops when the page says so.
#  3. Without the node key, the node is reported as "nokey" and never retried in a loop. At a terminal,
#     nodekey keeps a node's pinned identity unless you say to trust a new one, and logs in once.
#  4. A stale pid file never makes Arteria signal another process, or keeps the sampler from starting.
#  5. install hooks itself in and adds its menu line right after Statistic in Traffic Analyzer (last in
#     Network Tools on routers without it); update and update dev install only a whole download of the
#     right version, from this repository's branches; uninstall removes everything it added and nothing else.
#
# Usage: .github/tests/router.sh [path/to/arteria.sh]   (needs busybox, python3; about 20 s)
set -eu
here=$(cd "$(dirname "$0")" && pwd)
script=${1:-$here/../../arteria.sh}
case "$script" in /*) ;; *) script=$PWD/$script ;; esac
asp=$(dirname "$script")/arteria.asp
bb=$(command -v busybox) || { echo "::error::router.sh needs busybox installed"; exit 1; }
bash_bin=$(command -v bash)
t=$(mktemp -d); trap 'pkill -f "$t/" 2>/dev/null || true; rm -rf "$t"' EXIT
R=$t/root; F=$t/fix; B=$t/bin; N=$t/node-bin
mkdir -p "$R/jffs/addons" "$R/jffs/scripts" "$R/www/user" "$R/www/require/modules" "$R/tmp" "$R/usr/sbin" "$R/var/lib/misc" "$F" "$B" "$N" "$t/proc/net"
fail=0
ok()  { echo "ok    $*"; }
bad() { echo "FAIL  $*"; fail=1; }

# ---- Merlin's BusyBox commands, and nothing else ---------------------------------------------
"$bb" --list > "$t/bb.list"
grep -v '^#' "$here/merlin-applets.txt" | while IFS= read -r a; do
	[ -n "$a" ] || continue
	if grep -qxF -- "$a" "$t/bb.list"; then ln -s "$bb" "$B/$a"
	elif p=$(command -v -- "$a"); then ln -s "$p" "$B/$a"   # e.g. flock: Merlin has it, Debian's BusyBox doesn't
	fi
done
for a in logger mount umount uname; do rm -f "$B/$a"; done
printf '#!%s sh\nshift 2; echo "$*" >> "%s/syslog"\n' "$bb" "$t" > "$B/logger"
# mount and umount keep a /proc/mounts as the kernel does: mounts at one place stack, and umount removes the top one
printf '#!%s sh\nfor a; do l=$a; done\necho "tmpfs $l tmpfs rw,relatime 0 0" >> "%s/proc/mounts"\n' "$bb" "$t" > "$B/mount"
printf '#!%s sh\nf=%s/proc/mounts\ngrep -q " $1 " "$f" 2>/dev/null || { echo "umount: $1: not mounted" >&2; exit 1; }\nawk -v m="$1" '"'"'{ l[NR] = $0; if ($2 == m) k = NR } END { for (i = 1; i <= NR; i++) if (i != k) print l[i] }'"'"' "$f" > "$f.n"\ncat "$f.n" > "$f"\n' "$bb" "$t" > "$B/umount"
chmod +x "$B/mount" "$B/umount"
menu_mounts() { grep -c " $R/www/require/modules/menuTree.js " "$t/proc/mounts" 2>/dev/null; }
# another addon mounts the menu again without unmounting it first
stack_menu() { echo "tmpfs $R/www/require/modules/menuTree.js tmpfs rw,relatime 0 0" >> "$t/proc/mounts"; }
printf '#!%s sh\n[ "$1" = -o ] && echo ASUSWRT-Merlin || echo Linux\n' "$bb" > "$B/uname"

# ---- the router ------------------------------------------------------------------------------
NODE=02:10:00:00:00:80; S2=02:10:00:00:00:81; S5=02:10:00:00:00:84
cat > "$B/nvram" <<EOF
#!$bb sh
# the router's own authorized SSH keys are kept in a file, so a test can see what Arteria adds and removes
[ "\$1" = set ] && case "\$2" in sshd_authkeys=*) printf '%s' "\${2#sshd_authkeys=}" > "$t/router-authkeys" ;; esac
[ "\$1" = get ] || exit 0
case "\$2" in
	sshd_authkeys) cat "$t/router-authkeys" 2>/dev/null ;;
	sshd_pass) cat "$t/sshd-pass" 2>/dev/null || echo 1 ;;   # Allow Password Login (a test turns it off)
	cfg_alias) echo 'Living "room"' ;;   # the router's AiMesh location
	productid) echo RT-AX86U ;; buildno) echo 388.13 ;; extendno) echo 0 ;; firmver) echo 3.0.0.4 ;;
	wl0_ifname) echo eth6 ;; wl1_ifname) echo eth7 ;; wl0_nband) echo 2 ;; wl1_nband) echo 1 ;;
	wl0_vifs) echo wl0.1 ;; wl0_ssid|wl1_ssid) echo 'Home "net"' ;; wl0.1_ssid) echo 'Guest <net>' ;; lan_netmask) echo 255.255.255.0 ;;
	lan_ifnames) if [ -f "$t/ax88u" ]; then echo "eth1 eth2 eth3 eth4 eth5 eth6 eth7"; elif [ -f "$t/gnp-access" ]; then echo "eth4 eth3 eth1 eth5 eth6 eth7"; else echo "eth4 eth3 eth2 eth1 eth5 eth6 eth7"; fi ;; wan0_gw_ifname|wan0_ifname) echo eth0 ;; wan0_proto) echo dhcp ;;
	wans_dualwan) cat "$t/dualwan" 2>/dev/null || echo "wan none" ;; wan1_ifname) echo usb0 ;; wan1_proto) echo dhcp ;; wans_mode) echo lb ;;   # a test turns dual WAN on
	lan_ipaddr) echo 192.168.50.1 ;; http_username) echo admin ;; sshd_port) echo 2222 ;; sshd_enable) echo 1 ;;
	jffs2_scripts) echo 1 ;; rc_support) echo "mssid 2.4G 5G usbX1 bwdpi wl6 amas" ;;
	# AiMesh's list of the nodes it's in touch with: saving a setting empties it for minutes (a test sets no-device-list)
	cfg_device_list) [ -f "$t/no-device-list" ] || echo "<RP-AX56>192.168.50.10>$NODE>0<GT6>192.168.1.1>02:10:00:00:00:90>0" ;;
	# every node that has joined (node, its 2.4 and 5 GHz backhaul addresses, when): kept across saves
	cfg_relist) echo "<$NODE>$S2>$S5>1761147712" ;;
	dhcp_staticlist) echo "<02:CC:00:00:00:04>192.168.50.20>>" ;;
	custom_clientlist) echo "<Living room TV>02:CC:00:00:00:05>0>23>><Kids \"tablet\"\\\\>02:CC:00:00:00:13>0>21>>" ;;
esac
EOF
# Wi-Fi clients: counters grow with the clock, so two samples differ
cat > "$F/assoc" <<EOF
eth6 02:CC:00:00:00:01 5000000 40000
eth6 02:CC:00:00:00:02 2000 3000
eth6 $S2 20000 1000
eth7 02:CC:00:00:00:03 12000000 700000
eth7 02:CC:00:00:00:04 1500000 120000
eth7 $S5 6000000 400000
EOF
cat > "$B/wl" <<EOF
#!$bb sh
[ "\$1" = -i ] && { ifc=\$2; shift 2; }
case "\$1" in
	isup) echo 1 ;;
	# access point (1) or client (0): the node's eth2 is its Wi-Fi uplink, unless a test puts the node on an Ethernet backhaul;
	# node-not-ap: none of the node's interfaces is an access point
	ap) if [ -f "$t/node-not-ap" ]; then echo 0; elif [ "\$ifc" = eth2 ] && [ ! -f "$t/node-wired" ]; then echo 0
		elif [ "\$ifc" = eth1 ] && [ -f "$t/node-dpsta" ]; then echo 0; else echo 1; fi ;;
	assoclist) awk -v i="\$ifc" '\$1 == i { print "assoclist", \$2 }' "$F/assoc" ;;
	sta_info)
		awk -v i="\$ifc" -v m="\$2" -v now="\$(date +%s)" '\$1 == i && \$2 == m {
			printf "[VER 8] STA %s:\n\t aid:3\n\t idle 2 seconds\n\t in network 4100 seconds\n", m
			printf "\t tx total pkts: 1\n\t tx total bytes: %.0f\n\t rx data pkts: 1\n\t rx data bytes: %.0f\n", 9000000000 + \$3 * (now % 100000), 1000000000 + \$4 * (now % 100000)
			# Wi-Fi 7 multi-link devices, as an RT-BE96U prints them: the driver gives their own address
			if (m ~ /:(03|12)\$/) printf "\t MLO: peer mld address : 3c:00:5e:00:53:%s \n\t MLO: tx nrate:\n\t link_id[0]: eht mcs 11 Nss 2 Tx Exp 0 bw160 ldpc 2xLTF GI 0.8us auto\n\t link_id[2]: auto\n", substr(m, 16)
			printf "\t rate of last tx pkt: 864000 kbps - 1000 kbps\n\t rate of last rx pkt: 650000 kbps\nsmoothed rssi: -58\n"
			if (m !~ /:13\$/) printf "\t flags 0x1e13b: WME N_CAP VHT_CAP HE_CAP AMPDU AMSDU\n\t OMI 0x0000: 20Mhz rx=1ss tx=1ss\n\t tx nrate\n\t he mcs 11 Nss 2 Tx Exp 0 bw80 ldpc 2xLTF GI 0.8us auto\n\t rx nrate\n\t he mcs 9 Nss 1 Tx Exp 0 bw80 ldpc\n\t link bandwidth = 80 MHZ\n" }' "$F/assoc" ;;
	*) exit 1 ;;
esac
EOF
# br0, and a Guest Network Pro bridge (br52) that reaches LAN port eth3 through its VLAN interface eth3.52
cat > "$B/brctl" <<EOF
#!$bb sh
case "\$1 \$2" in
	'showstp br0') printf 'br0\n bridge id\neth1 (4)\n port id\neth5 (5)\neth6 (6)\neth7 (7)\nwds1.0.1 (9)\nbond0 (3)\n' ;;
	'showmacs br0') printf 'port no\tmac addr\t\tis local?\tageing timer\n  5\t02:cc:00:00:00:09\tno\t\t   0.11\n  9\t02:cc:00:00:00:11\tno\t\t   0.20\n  6\t00:00:5e:00:53:fc\tyes\t\t   0.00\n'
		[ -f "$t/bond" ] && printf '  3\t02:cc:00:00:00:a1\tno\t\t   0.40\n' ;;   # a NAS on LAN 3+4, bonded
	'showstp br52') printf 'br52\n bridge id\neth3.52 (1)\n port id\nwl0.2 (2)\n' ;;
	'showmacs br52') printf 'port no\tmac addr\t\tis local?\tageing timer\n  1\t02:cc:00:00:00:52\tno\t\t   1.10\n  1\t02:cc:00:00:00:09\tno\t\t   1.10\n' ;;
	# a test gives LAN 3 (eth2) to Guest Network Pro's VLAN 53 in Access mode: in br53 alone, untagged, a TV on it
	'showstp br53') printf 'br53\n bridge id\neth2 (1)\n port id\nwl1.2 (2)\n' ;;
	'showmacs br53') printf 'port no\tmac addr\t\tis local?\tageing timer\n  1\t02:cc:00:00:00:53\tno\t\t   0.70\n' ;;
esac
EOF
# The firmware's port map ('rc port_status', on stderr), with the router's numbering: the RT-AX86U's, or, when a test says so,
# the RT-AX88U's, whose LAN 1-4 are eth4-eth1 and whose LAN 5-8 all sit behind eth5 (only LAN 7 has a device, at 100 Mb/s)
cat > "$B/rc" <<EOF
#!$bb sh
[ "\$1" = port_status ] || exit 0
[ -f "$t/rc-hang" ] && exec sleep 601   # a test: the firmware's port map stops answering
p() { printf ' phy_port_id=%s, label_name=%s, cap=2, cap_name=LAN, max_rate=1000, ifname=%s, state=%s, link_rate=%s, duplex=full, tx_packets=1, rx_packets=1, tx_bytes=1, rx_bytes=1, crc_errors=0\\n' "\$@" >&2; }
p 4 W0 eth0 up 1000
[ -f "$t/rc-usb-first" ] && printf ' phy_port_id=-1, label_name=U1, cap=8, cap_name=USB, max_rate=5000, ifname=(null), state=down, link_rate=0\\nusb_path=1-1, node=x, type=storage, manufacturer=Acme, product=Stick, serial=SECRET123\\n' >&2
if [ -f "$t/ax88u" ]; then p 3 L1 eth4 down 0; p 2 L2 eth3 down 0; p 1 L3 eth2 down 0; p 0 L4 eth1 down 0; p 8 L5 eth5 down 0; p 9 L6 eth5 down 0; p 10 L7 eth5 up 100; p 11 L8 eth5 down 0
else s2="down 0"; s3="down 0"; [ -f "$t/l2up" ] && s2="up 1000"; [ -f "$t/bond" ] && s3="up 1000"   # tests: LAN 2 up; LAN 3+4 bonded
	s4=\$s3; [ -f "$t/gnp-access" ] && s3="up 1000"   # LAN 3 alone, given to a VLAN
	p 3 L1 eth4 down 0; p 2 L2 eth3 \$s2; p 1 L3 eth2 \$s3; p 0 L4 eth1 \$s4; p 7 L5 eth5 up 2500; fi
[ -f "$t/rc-usb-first" ] || printf ' phy_port_id=-1, label_name=U1, cap=8, cap_name=USB, max_rate=5000, ifname=(null), state=down, link_rate=0\\nusb_path=1-1, node=x, type=storage, manufacturer=Acme, product=Stick, serial=SECRET123\\n' >&2
# the AiMesh nodes' ports, which the firmware prints after the router's own (here in the same format; their L1 is a node's eth1)
[ -f "$t/rc-nodes" ] && { p 0 W0 eth4 up 1000; p 1 L1 eth1 up 1000; p 2 L2 eth2 up 1000; }
exit 0
EOF
# 'service start_x', as the router's rc runs it: service-event, with "start" and "x"
printf '#!%s sh\na=${1%%%%_*}; exec "%s" sh "%s/jffs/scripts/service-event" "$a" "${1#*_}"\n' "$bb" "$bb" "$R" > "$B/service"
cat > "$t/proc/net/dev" <<'EOF'
Inter-|   Receive                                                |  Transmit
 face |bytes    packets errs drop fifo frame compressed multicast|bytes    packets errs drop fifo colls carrier compressed
  eth0: 29125544074 24245912 0 994 0 0 0 816 7883399323 10409911 0 0 0 0 0 0
  eth1: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
  eth5: 78941131 419678 0 0 0 0 0 2655 466104548 652685 0 0 0 0 0 0
  eth6: 36927904 221172 0 0 0 637609 0 0 63250738 306987 445 0 0 0 0 0
  eth7: 3774351766 4653250 0 21 0 0 0 27194 14871487368 12052532 0 3262 0 0 0 0
wds1.0.1: 962647865 2228803 0 5159 0 0 0 45379 9796037641 8283991 0 0 0 0 0 0
  bond0: 5000000 4000 0 0 0 0 0 0 9000000 7000 0 0 0 0 0 0
    br0: 4630432670 7044139 0 0 0 0 0 0 24640308964 20233741 0 0 0 0 0 0
  usb0: 1234567890 900000 0 0 0 0 0 0 98765432 400000 0 0 0 0 0 0
EOF
printf 'IP address       HW type     Flags       HW address            Mask     Device\n192.168.50.30    0x1         0x2         02:cc:00:00:00:01     *        br0\n192.168.50.31    0x1         0x0         00:00:00:00:00:00     *        br0\n' > "$t/proc/net/arp"
printf '#!%s sh\n[ "$1 $2 $3" = "-6 neigh show" ] && printf "2001:db8::12 lladdr 02:cc:00:00:00:12 REACHABLE\\nfe80::12 lladdr 02:cc:00:00:00:12 STALE\\n2001:db8::99 FAILED\\n"\n' "$bb" > "$B/ip"
echo "25588.76 90000.00" > "$t/proc/uptime"; echo "1.39 1.28 1.27 3/216 4894" > "$t/proc/loadavg"
for i in eth0 eth1 eth2 eth3 eth4 eth5 eth6 eth7 br0; do mkdir -p "$t/sys/class/net/$i"; done
mkdir -p "$t/sys/class/net/br0/bridge" "$t/sys/class/net/br52/bridge"   # the LAN bridges
echo 00:00:5e:00:53:fc > "$t/sys/class/net/br0/address"; echo 00:00:5e:00:53:fd > "$t/sys/class/net/eth7/address"
echo 00:00:5e:00:53:fc > "$t/sys/class/net/eth6/address"
for i in eth0 eth5; do echo 1 > "$t/sys/class/net/$i/carrier"; done
for i in eth1 eth2 eth3 eth4; do echo 0 > "$t/sys/class/net/$i/carrier"; echo -1 > "$t/sys/class/net/$i/speed"; done
echo 1000 > "$t/sys/class/net/eth0/speed"; echo 2500 > "$t/sys/class/net/eth5/speed"
printf '{"%s":{"sta2g":"%s","sta5g":"%s","sta6g":""}}' "$NODE" "$S2" "$S5" > "$R/tmp/relist.json"
printf '{"misc":{"cfg_alias":"Hall"}}' > "$R/tmp/$NODE.json"
printf '{"%s":{"2G":{"02:CC:00:00:00:11":{"ip":"192.168.50.4","rssi":"-49"}}}}' "$NODE" > "$R/tmp/clientlist.json"
printf '{"02:CC:00:00:00:03":{"mac":"02:CC:00:00:00:03","name":"Client","vendor":"Apple","type":0}}' > "$R/jffs/nmp_cl_json.js"
printf '1794400000 02:cc:00:00:00:04 192.168.50.20 Pixel-8 *\n' > "$R/var/lib/misc/dnsmasq.leases"
printf 'am_settings_get() { :; }\n' > "$R/usr/sbin/helper.sh"
# Laid out like the RT-AX86U's menuTree.js in Merlin 3004.388.13 (menuTree_bwdpi_traffic_analyzer.js):
# Traffic Monitor is a tab in two menus (Traffic Manager, hidden on this model, and Traffic Analyzer,
# where Statistic follows Traffic Monitor's hidden sub-pages), code elsewhere also builds Traffic
# Monitor tabs (never to be touched), and Network Tools ends with its "NULL" entry.
cat > "$R/www/require/modules/menuTree.js" <<'EOF'
define(function(){
	var menuTree = {
		list: [
			{
				menuName: "<#Menu_TrafficManager#>",
				index: "menu_QoS",
				tab: [
					{url: "QoS_EZQoS.asp", tabName: "<#menu5_3_2#>"},
					{url: "Main_TrafficMonitor_realtime.asp", tabName: "<#traffic_monitor#>"},
					{url: "Main_TrafficMonitor_last24.asp", tabName: "__INHERIT__"},
					{url: "Main_TrafficMonitor_daily.asp", tabName: "__INHERIT__"},
					{url: "AdaptiveQoS_InternetSpeed.asp", tabName: "<#InternetSpeed#>"},
				]
			},
			{
				menuName: "<#Traffic_Analyzer#>",
				index: "menu_TrafficAnalyzer",
				tab: [
					{url: "Main_TrafficMonitor_realtime.asp", tabName: "<#traffic_monitor#>"},
					{url: "Main_TrafficMonitor_last24.asp", tabName: "__INHERIT__"},
					{url: "Main_TrafficMonitor_daily.asp", tabName: "__INHERIT__"},
					{url: "Main_TrafficMonitor_monthly.asp", tabName: "__INHERIT__"},
					{url: "Main_TrafficMonitor_settings.asp", tabName: "__INHERIT__"},
					{url: "TrafficAnalyzer_Statistic.asp", tabName: "<#Statistic#>"},
					{url: "AdaptiveQoS_TrafficLimiter.asp", tabName: "Traffic Limiter"},
                                        {url: "NULL", tabName: "__INHERIT__"}
				]
			},
			{
				menuName: "<#menu5#>",
				index: "menu_Setting",
				tab: [
					{url: "Advanced_Privacy.asp", tabName: "<#menu_privacy#>"},
					{url: "Tools_OtherSettings.asp", tabName: "Tweaks"},
					{url: "NULL", tabName: "__INHERIT__"}
				]
			},
			{
				menuName: "<#Network_Tools#>",
				index: "menu_NekworkTool",
				tab: [
					{url: "Main_Analysis_Content.asp", tabName: "<#Network_Analysis#>"},
					{url: "Main_Netstat_Content.asp", tabName: "Netstat"},
					{url: "Advanced_Wireless_Survey.asp", tabName: "Site Survey"},
					{url: "NULL", tabName: "__INHERIT__"}
				]
			}
		],
		exclude: {
			menus: function(){ var retArray = []; return retArray; },
			tabs: function(){ var retArray = []; return retArray; }
		}
	};
	var fix = function(i, index){
		if(i == 2) menuTree.list[i].tab[index] = {url: "Main_TrafficMonitor_realtime.asp", tabName: "<#traffic_monitor#>"};
		else menuTree.list[i].tab[index] = {url: "Main_TrafficMonitor_realtime.asp", tabName: "<#traffic_monitor#>"};
	};
	return menuTree;
});
EOF

# ---- the node: its own nvram and wl, reached through a stand-in dbclient ----------------------------
cat > "$F/node-assoc" <<'EOF'
eth1 00:00:5E:00:53:FC 1000 2000
eth2 00:00:5E:00:53:FD 3000 4000
wl0.1 02:CC:00:00:00:11 4000 1000
wl1.1 02:CC:00:00:00:12 5000000 60000
wl1.1 02:CC:00:00:00:13 800000 90000
EOF
sed "s#$F/assoc#$F/node-assoc#" "$B/wl" > "$N/wl"
printf '#!%s sh\n[ -f "%s/node-cut-crash" ] && kill -SEGV $$\nexec "%s" cut "$@"\n' "$bb" "$t" "$bb" > "$N/cut"   # a node whose cut can crash
cat > "$N/nvram" <<EOF
#!$bb sh
# the node's own authorized SSH keys, in a file: nodekey adds the router's key here
case "\$1 \$2" in
	'get sshd_authkeys') cat "$t/node-authkeys" 2>/dev/null ;;
	'set sshd_authkeys='*) printf '%s' "\${2#sshd_authkeys=}" > "$t/node-authkeys" ;;
	'commit '*) ;;
	*) case "\$2" in wl0_ifname) echo eth1 ;; wl1_ifname) echo eth2 ;; wl0_vifs) echo wl0.1 ;; wl1_vifs) echo wl1.1 ;; wl0_nband) echo 2 ;; wl1_nband) echo 1 ;;
		lan_ifnames) echo "eth3 eth1 eth2 wl0.1 wl1.1" ;; wan_ifnames) echo eth0 ;;   # a LAN port, its radios; its WAN port (its uplink on an Ethernet backhaul)
		wl0_ssid|wl1_ssid|wl0.1_ssid) echo 'Home "net"' ;; wl1.1_ssid) printf '%s\n' 'Guest <net> \1' ;;   # the main network, and a guest one on wl1.1 (a backslash: escaped for JSON)
		sta_phy_ifnames) [ -f "$t/node-dpsta" ] && echo dpsta || echo eth2 ;;   # its 5 GHz radio's own interface is its uplink to the router (a Wi-Fi backhaul)
		dpsta_ifnames) [ -f "$t/node-dpsta" ] && echo "eth1 eth2" ;;   # a node that joins both radios' uplinks into one interface, dpsta
		sta_ifnames) [ -f "$t/node-all-listed" ] && echo "eth1 wl0.1 wl1.1"
			[ -f "$t/node-wired" ] || [ -f "$t/node-dpsta" ] && echo "eth1 eth2" ;;   # an Ethernet backhaul: its radios are still named as possible uplinks
		wl0_mode) [ -f "$t/node-all-listed" ] && echo psr ;; esac ;;
esac
EOF
# The node's bridge: the router (and a device of the router's) behind its uplink, its 5 GHz radio's own interface (eth2) on a Wi-Fi
# backhaul or its WAN port (eth0) on an Ethernet one, and a device on its LAN port eth3 (two, behind a switch, when a test says so).
# And a VLAN's bridge (br53, Guest Network Pro): LAN port eth4 given to the VLAN, untagged, so not in lan_ifnames, with a TV on it;
# the VLAN on its uplink and its other LAN port, and on a Wi-Fi network (wl0.1.53), with a phone on it: not a wired port
cat > "$N/brctl" <<EOF
#!$bb sh
case "\$1 \$2" in
	'showstp br0') p2=eth3; [ -f "$t/node-bond" ] && p2=bond0   # its LAN ports bonded: the bond is in the bridge in their place
		printf 'br0\n bridge id\neth0 (1)\n port id\n%s (2)\neth1 (3)\neth2 (4)\nwl0.1 (5)\nwl1.1 (6)\n' \$p2 ;;
	'showmacs br0') u=4; [ -f "$t/node-wired" ] && u=1
		printf 'port no\tmac addr\t\tis local?\tageing timer\n  %s\t00:00:5e:00:53:fc\tno\t\t   0.10\n  %s\t02:cc:00:00:00:01\tno\t\t   0.30\n' \$u \$u
		printf '  2\t02:cc:00:00:00:31\tno\t\t   1.20\n  5\t02:cc:00:00:00:11\tno\t\t   0.50\n  3\t02:10:00:00:00:80\tyes\t\t   0.00\n'
		[ -f "$t/node-switch" ] && printf '  2\t02:cc:00:00:00:32\tno\t\t   2.00\n' ;;
	'showstp br53') printf 'br53\n bridge id\neth0.53 (1)\n port id\neth3.53 (2)\neth4 (3)\nwl0.1.53 (4)\n' ;;
	'showmacs br53') printf 'port no\tmac addr\t\tis local?\tageing timer\n  3\t02:cc:00:00:00:33\tno\t\t   0.40\n  4\t02:cc:00:00:00:34\tno\t\t   0.60\n'
		[ -f "$t/node-wired" ] && printf '  1\t00:00:5e:00:53:fc\tno\t\t   0.10\n' ;;
esac
exit 0
EOF
mkdir -p "$t/node-sys/class/net/eth0/brport" "$t/node-sys/class/net/eth3/brport" "$t/node-sys/class/net/br0/bridge"   # both ports in its bridge
for i in eth0.53 eth3.53 eth4 wl0.1.53; do mkdir -p "$t/node-sys/class/net/$i/brport"; done; mkdir -p "$t/node-sys/class/net/br53/bridge"
echo 1 > "$t/node-sys/class/net/eth4/carrier"; echo 100 > "$t/node-sys/class/net/eth4/speed"
echo 0 > "$t/node-sys/class/net/eth0/carrier"; echo -1 > "$t/node-sys/class/net/eth0/speed"   # up only on an Ethernet backhaul
echo 1 > "$t/node-sys/class/net/eth3/carrier"; echo 1000 > "$t/node-sys/class/net/eth3/speed"
export AR_NODE_SYS="$t/node-sys"
cat > "$B/dbclient" <<EOF
#!$bb sh
# a node that accepts only the router's Arteria key
[ "\$1 \$2" = "-o help" ] && { printf 'Available options:\\n\\tBatchMode\\n\\tPort\\n' >&2; exit 0; }
printf '%s\\n' "\$*" | head -n 1 >> "$t/dbclient.args"   # its options (a node script's lines after the first aren't)
y=0; for a in "\$@"; do [ "\$a" = -y ] && y=1; done
keys=""; while [ \$# -gt 1 ]; do [ "\$1" = -i ] && keys="\$keys \$2"; shift; done
# root's own key (it says "userkey") opens the node only when a test says so; Arteria's key ("key") as below
own=0; user=0; for k in \$keys; do [ -s "\$k" ] || continue; if [ "\$(cat "\$k")" = userkey ]; then [ -f "$t/node-accepts-user" ] && user=1; else own=1; fi; done
# the node's identity (host key), only when a test sets one. Like Dropbear's dbclient: a host seen for the first
# time is pinned only with -y; without it, it prints the fingerprint and refuses (no terminal, or BatchMode).
if [ -f "$t/node-identity" ]; then
	kh="\$HOME/.ssh/known_hosts"; id=\$(cat "$t/node-identity")
	if grep -q "^192.168.50.10 " "\$kh" 2>/dev/null; then
		grep -qx "192.168.50.10 ssh-ed25519 \$id" "\$kh" || { printf 'dbclient: Connection to admin@192.168.50.10:2222 exited:\\n\\nHost key mismatch for 192.168.50.10 !\\nIf you know that the host key is correct you can\\nremove the bad entry from ~/.ssh/known_hosts\\n' >&2; exit 1; }
	elif [ \$y = 1 ]; then mkdir -p "\$HOME/.ssh"; echo "192.168.50.10 ssh-ed25519 \$id" >> "\$kh"
	else printf "\\nHost '192.168.50.10' is not in the trusted hosts file.\\n(ssh-ed25519 fingerprint SHA256:%s)\\n\\ndbclient: Connection to admin@192.168.50.10:2222 exited: Didn't validate host key\\n" "\$id" >&2; exit 1; fi
	# a password typed at a terminal (nodekey): the right one, always
	if [ -z "\$keys" ] && [ -t 0 ]; then echo "password login to \$id" >> "$t/dbclient.pw"; exec env PATH="$N:$B" "$bb" sh -c "\$1"; fi
	# Arteria's key works only once the node lists it
	grep -q AAAAC3NzaC1lZDI1NTE5AAAAITEST "$t/node-authkeys" 2>/dev/null || own=0
fi
[ \$own = 1 ] || [ \$user = 1 ] || { echo "dbclient: Connection to admin@192.168.50.10:2222 exited: No auth methods could be used." >&2; exit 1; }
# Arteria's node script comes as the command itself (the node's login shell runs it); anything else is run as it is
case "\$1" in
	"# arteria node script"*) echo "node-script N=\$(printf '%s\\n' "\$1" | sed -n 's/^N=//p')\$(printf '%s\\n' "\$1" | grep -q '^T=1' && echo ' traced')" >> "$t/dbclient.cmds" ;;
	*) echo "\$1" >> "$t/dbclient.cmds"; exec env PATH="$N:$B" "$bb" sh -c "\$1" ;;
esac
# A node script: like the real dbclient this stays this process (Arteria stops a session by its pid, and checks that the pid is a
# dbclient), and stopping it ends the node's side. AR_NODE_SESSION marks the node's side, so a test can see that it's gone.
if [ -f "$t/node-hostile" ]; then env AR_NODE_SESSION="$t" "$bb" sh "$t/node-hostile" < /dev/null &   # a node that sends anything but counters
elif [ -f "$t/node-tee" ]; then env AR_NODE_SESSION="$t" PATH="$N:$B" "$bb" sh -c "\$1" < /dev/null | tee "$t/node-last.out" &   # what the node sent
else env AR_NODE_SESSION="$t" PATH="$N:$B" "$bb" sh -c "\$1" < /dev/null &
fi
c=\$!
trap 'kill \$c 2>/dev/null; exit 0' TERM INT HUP
wait \$c
EOF
printf '#!%s sh\nf=""; while [ $# -gt 0 ]; do [ "$1" = -f ] && f=$2; shift; done\n[ -n "$f" ] && printf "key\\n" > "$f" && echo pub > "$f.pub"\necho "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAITEST admin@router"\n' "$bb" > "$B/dropbearkey"
for f in "$B"/* "$N"/*; do [ -L "$f" ] || chmod +x "$f"; done   # the stand-ins; never the symlinked system tools

echo 'enable -n test [ printf echo' > "$t/no-builtins.sh"
# the node's own /proc/net/dev: its uplink (eth2, a client of the router) with its counters
# (dpsta, which joins both radios' uplinks on a node that has it, counts what they count)
mkdir -p "$t/node-proc/net"; printf 'Inter-|   Receive\n face |bytes    packets\n  eth2: 7340032 5000 0 0 0 0 0 0 1048576 3000 0 0 0 0 0 0\n  eth1: 99 1 0 0 0 0 0 0 99 1 0 0 0 0 0 0\n dpsta: 7340131 5001 0 0 0 0 0 0 1048675 3001 0 0 0 0 0 0\n  eth0: 8000 80 0 0 0 0 0 0 9000 90 0 0 0 0 0 0\n  eth3: 524288 400 0 0 0 0 0 0 3145728 2100 0 0 0 0 0 0\n  eth4: 65536 60 0 0 0 0 0 0 131072 90 0 0 0 0 0 0\n' > "$t/node-proc/net/dev"
export AR_NODE_PROC="$t/node-proc"
run()  { AR_ROOT="$R" AR_PROC="$t/proc" AR_SYS="$t/sys" PATH="$B" BASH_ENV="$t/no-builtins.sh" "$bash_bin" "$script" "$@"; }
runa() { AR_ROOT="$R" AR_PROC="$t/proc" AR_SYS="$t/sys" PATH="$B" "$bb" ash "$script" "$@"; }

# ---- what both halves use -------------------------------------------------------------------
# The checks come in two halves that CI runs side by side: ROUTER_PART=sampling (a sample, the sampler, the AiMesh node
# sessions, the guard) and ROUTER_PART=install (install, the hooks, the menu, update, doctor, uninstall). Without it, both.
PART=${ROUTER_PART:-all}
W=$R/www/user/arteria
inst="$R/jffs/addons/arteria/arteria.sh"
runi() { AR_ROOT="$R" AR_PROC="$t/proc" AR_SYS="$t/sys" PATH="$B" "$bb" ash "$inst" "$@"; }
# waitfor SECONDS COMMAND...: retry COMMAND every 0.1 s until it succeeds, for at most SECONDS, instead of a fixed
# sleep. It only waits: the checks after it decide (and say) whether what it waited for happened.
waitfor() { local end=$(( $(date +%s%N) / 1000000 + $1 * 1000 )); shift; until "$@"; do [ $(( $(date +%s%N) / 1000000 )) -ge $end ] && return 0; sleep 0.1; done; }
seq_at_least() { [ "$(grep -o '"seq":[0-9]*' "$W/live.htm" 2>/dev/null | cut -d: -f2)" -ge "$1" ] 2>/dev/null; }
sampler_gone() { [ ! -f "$R/tmp/arteria/sampler.pid" ]; }
no_session() { ! pgrep -f "$B/dbclient" > /dev/null 2>&1 && ! grep -qsa "AR_NODE_SESSION=$t" /proc/[0-9]*/environ; }

if [ "$PART" != install ]; then
# ---- 1: one sample --------------------------------------------------------------------------
mkdir -p "$R/jffs/addons/arteria"
runa sample > "$t/sample.json" 2> "$t/sample.err" || true
[ -s "$t/sample.err" ] && { bad "'sample' printed errors:"; cat "$t/sample.err"; }
# BusyBox's shell opens an input file before it sees a later 2>/dev/null: "cmd < file 2>/dev/null" still prints "can't open"
# when the file is gone (a process that just ended, its /proc/<pid>/cmdline), and the sampler's log shows it as an error
if grep -nE '< ("[^"]+"|\$[^ ]+) 2>/dev/null' "$script"; then bad "an input file opened before its errors are silenced (the lines above)"
else ok "every input file is opened after its errors are silenced (2>/dev/null < file)"; fi
mv "$R/var/lib/misc/dnsmasq.leases" "$t/leases.bak" 2>/dev/null
runa sample > /dev/null 2> "$t/sample-nl.err" || true
mv "$t/leases.bak" "$R/var/lib/misc/dnsmasq.leases" 2>/dev/null
[ -s "$t/sample-nl.err" ] && { bad "'sample' without a DHCP leases file printed errors:"; cat "$t/sample-nl.err"; } || ok "'sample' without a DHCP leases file prints no errors"
run sample > "$t/sample2.json" 2> "$t/sample2.err" || true
# debug: router facts and classification counts for an issue, never a name, host name, MAC or IP
run debug > "$t/debug.out" 2>&1 || true
if grep -q '^Saved icons: ' "$t/debug.out" && grep -q '^Detected types: ' "$t/debug.out" && grep -q '^Private MACs: ' "$t/debug.out" \
	&& grep -q '^Wi-Fi:       wl0.1 radio 0 (2.4 GHz), channel ?, mode ap, bridge none, other network, up=1, clients=0$' "$t/debug.out" \
	&& grep -q '^Wi-Fi:       eth6 radio 0 (2.4 GHz), .* main network' "$t/debug.out" \
	&& grep -q '^Port map:    LAN 1 eth4 down 0, LAN 2 eth3 down 0, LAN 3 eth2 down 0, LAN 4 eth1 down 0, LAN 5 eth5 up 2500 ' "$t/debug.out" \
	&& grep -q '^Client list: 2Gx1$' "$t/debug.out" && grep -q '^    backhaul: 5 GHz on eth7, -58 dBm, last packets 864/650 Mb/s, idle 2 s, ax 2 streams 80 MHz$' "$t/debug.out" \
	&& ! grep -qE 'Living room|tablet|Pixel-8|Hall|Home|Guest|SECRET|192\.168\.|02:[Cc][Cc]|02:10:00' "$t/debug.out"; then ok "debug: counts and settings only, no names, network names, MACs or IPs"
else bad "debug output:"; cat "$t/debug.out"; fi
[ -s "$t/sample2.err" ] && { bad "'sample' printed errors under bash without builtins:"; cat "$t/sample2.err"; }
python3 - "$t/sample.json" <<'EOF' && ok "sample: internet, ports, Wi-Fi clients, node and backhaul" || fail=1
import json, sys
s = json.load(open(sys.argv[1]))
assert s['wan'] == 'eth0', s['wan']
assert s['ports'] == ['eth4', 'eth3', 'eth2', 'eth1', 'eth5'], s['ports']
ifs = {r[0]: r for r in s['ifs']}
assert ifs['eth0'][1] == '29125544074' and ifs['eth0'][2] == '7883399323', ifs['eth0']
assert 'wds1.0.1' in ifs and 'eth5' in ifs and 'br0' not in ifs
sta = {r[2]: r for r in s['sta']}
assert len(sta) == 6, sta
r = sta['02:CC:00:00:00:03']
assert r[0] == 'eth7' and r[1] == '5' and r[5] == -58 and r[6] == 864 and r[7] == 650 and r[8] == 4100 and r[9] == 2, r
assert r[3].isdigit() and int(r[3]) > 9000000000, r   # big counters stay exact strings
assert r[13:] == ['3C:00:5E:00:53:03'] and all(len(x) == 13 for m, x in sta.items() if m != r[2]), sta   # a multi-link device's own address, as its driver gives it
links = {l[0]: l for l in s['links']}
assert links['eth5'] == ['eth5', 1, 2500] and links['eth1'] == ['eth1', 0, -1] and links['eth0'][2] == 1000, links
assert s['macs'] == [['eth5', '02:CC:00:00:00:09'], ['eth3', '02:CC:00:00:00:52']], s['macs']   # Guest Network Pro's br52 too, each address once
n = s['nodes'][0]
assert n['mac'] == '02:10:00:00:00:80' and n['ip'] == '192.168.50.10' and n['model'] == 'RP-AX56' and n['alias'] == 'Hall', n
assert n['sta'].split() == ['02:10:00:00:00:81', '02:10:00:00:00:84'], n['sta']
assert n['state'] == 'nokey' and n['c'] == [], n
assert '00:00:5E:00:53:FC' in s['own']
assert s['router']['model'] == 'RT-AX86U' and s['router']['fw'] == '3004.388.13_0' and s['router']['alias'] == 'Living "room"', s['router']
assert s['plab'] == {'eth4': '1', 'eth3': '2', 'eth2': '3', 'eth1': '4', 'eth5': '5'}, s['plab']   # the firmware's own numbers
assert s['nets'] == [['eth6', 'Home "net"', 1], ['wl0.1', 'Guest <net>', 0], ['eth7', 'Home "net"', 1]], s['nets']
EOF
# The RT-AX88U: its port map numbers LAN 1-4 the other way round, and puts LAN 5-8 behind eth5, whose own link is always up:
# eth5 counts as up only while one of LAN 5-8 is, at that port's speed (LAN 7 at 100 Mb/s here), and nothing else shows on it
touch "$t/ax88u"; runa sample > "$t/sample-88.json" 2>/dev/null || true; rm -f "$t/ax88u"
python3 - "$t/sample-88.json" <<'EOF' && ok "RT-AX88U: the ports are numbered as printed on the router, and LAN 5-8 behind one link show as one port, with its real speed" || fail=1
import json, sys
s = json.load(open(sys.argv[1]))
assert s['ports'] == ['eth1', 'eth2', 'eth3', 'eth4', 'eth5'], s['ports']
assert s['plab'] == {'eth4': '1', 'eth3': '2', 'eth2': '3', 'eth1': '4', 'eth5': '5-8'}, s['plab']
links = {l[0]: l for l in s['links']}
assert links['eth5'] == ['eth5', 1, 100, '7'], links['eth5']   # its own link (2500) says nothing about the ports
assert links['eth1'] == ['eth1', 0, -1], links['eth1']
EOF
# The firmware's port map with a USB port (and its device line) before the LAN ports, and the AiMesh nodes' ports after the
# router's own: the router's ports are numbered as before, and a node's port never counts as one of the router's
touch "$t/ax88u" "$t/rc-usb-first" "$t/rc-nodes"; runa sample > "$t/sample-88n.json" 2>/dev/null || true; rm -f "$t/ax88u" "$t/rc-usb-first" "$t/rc-nodes"
python3 - "$t/sample-88n.json" <<'EOF' && ok "port map: a USB port before the LAN ports, and the nodes' ports after the router's, change nothing" || fail=1
import json, sys
s = json.load(open(sys.argv[1]))
assert s['plab'] == {'eth4': '1', 'eth3': '2', 'eth2': '3', 'eth1': '4', 'eth5': '5-8'}, s['plab']
links = {l[0]: l for l in s['links']}
assert links['eth1'] == ['eth1', 0, -1], links['eth1']   # the node's L1 on its own eth1 is up; the router's LAN 4 isn't
EOF
# Guest Network Pro gives LAN 3 (eth2) to a VLAN in Access mode: it leaves lan_ifnames and is in that VLAN's bridge (br53)
# alone, untagged, with a TV on it. The router reads it as any LAN port: its number, link, counters, and the TV on it. A VLAN
# of the WAN port in a bridge (an ISP's IPTV profile: eth0.v0, eth0.10) is no LAN port, nor is a VLAN interface the port map
# doesn't list (a backhaul's, vlan501). Reported on SNBForums (#134, #137): the TV, or a switch, didn't show.
touch "$t/gnp-access"; cp "$t/proc/net/dev" "$t/dev.before"
mkdir -p "$t/sys/class/net/eth2/brport" "$t/sys/class/net/eth0.10/brport" "$t/sys/class/net/br53/bridge"
mkdir -p "$t/sys/class/net/eth0.v0/brport" "$t/sys/class/net/eth1.v0/brport" "$t/sys/class/net/vlan501/brport"
mkdir -p "$t/sys/class/net/eth9\"x/brport" "$t/sys/class/net/eth7\$(id)/brport" "$t/sys/class/net/eth8*/brport"   # names only root could make
echo 1 > "$t/sys/class/net/eth2/carrier"; echo 1000 > "$t/sys/class/net/eth2/speed"
echo '  eth2: 123456789 1000 0 0 0 0 0 0 987654321 2000 0 0 0 0 0 0' >> "$t/proc/net/dev"
runa sample > "$t/sample-gnp.json" 2>/dev/null || true
rm -rf "$t/gnp-access" "$t/sys/class/net/eth2/brport" "$t/sys/class/net/eth0.10" "$t/sys/class/net/br53" "$t/sys/class/net/eth9\"x" "$t/sys/class/net/eth7\$(id)" "$t/sys/class/net/eth8*" \
	"$t/sys/class/net/eth0.v0" "$t/sys/class/net/eth1.v0" "$t/sys/class/net/vlan501"; cp "$t/dev.before" "$t/proc/net/dev"
echo 0 > "$t/sys/class/net/eth2/carrier"; echo -1 > "$t/sys/class/net/eth2/speed"
python3 - "$t/sample-gnp.json" <<'EOF' && ok "a LAN port given to a VLAN (Access mode) is read: its number, link, counters and the TV on it; a WAN VLAN isn't a port, nor a name with a quote or a \$ in it" || fail=1
import json, sys
s = json.load(open(sys.argv[1]))
assert s['ports'] == ['eth4', 'eth3', 'eth1', 'eth5', 'eth2'], s['ports']
assert s['plab'].get('eth2') == '3', s['plab']
links = {l[0]: l for l in s['links']}
assert links['eth2'] == ['eth2', 1, 1000], links.get('eth2')
ifs = {r[0]: r for r in s['ifs']}
assert ifs['eth2'][1] == '123456789' and ifs['eth2'][2] == '987654321', ifs.get('eth2')
assert ['eth2', '02:CC:00:00:00:53'] in s['macs'], s['macs']
assert 'eth0' not in s['ports'] and s['wan'] == 'eth0', s['ports']
EOF
# Link aggregation: LAN 3 and 4 (eth2, eth1) bonded as bond0 for a NAS. The bridge has bond0, and learns the NAS there: one
# port, LAN 3+4, with the bond's own link and counters. And LAN 2 (eth3) as a VLAN interface whose own link says 10 Gb/s
# while the port map says 1000: the map's link, and its number.
mkdir -p "$t/sys/class/net/bond0/bonding" "$t/sys/class/net/bond0/brport"; echo "eth2 eth1" > "$t/sys/class/net/bond0/bonding/slaves"
echo 1 > "$t/sys/class/net/bond0/carrier"; echo 2000 > "$t/sys/class/net/bond0/speed"
echo 1 > "$t/sys/class/net/eth3/carrier"; echo 10000 > "$t/sys/class/net/eth3/speed"
touch "$t/bond" "$t/l2up"; runa sample > "$t/sample-bond.json" 2>/dev/null || true; rm -f "$t/bond" "$t/l2up"
rm -rf "$t/sys/class/net/bond0"; echo 0 > "$t/sys/class/net/eth3/carrier"; echo -1 > "$t/sys/class/net/eth3/speed"
python3 - "$t/sample-bond.json" <<'EOF' && ok "a bond (LAN 3+4) is one port with its NAS; a port whose own link disagrees with the port map takes the map's" || fail=1
import json, sys
s = json.load(open(sys.argv[1]))
assert s['ports'] == ['eth4', 'eth3', 'bond0', 'eth5'], s['ports']
assert s['plab'] == {'eth4': '1', 'eth3': '2', 'bond0': '3+4', 'eth5': '5'}, s['plab']
links = {l[0]: l for l in s['links']}
assert links['bond0'] == ['bond0', 1, 2000] and links['eth3'] == ['eth3', 1, 1000, '2'] and links['eth5'] == ['eth5', 1, 2500], links
assert ['bond0', '02:CC:00:00:00:A1'] in s['macs'], s['macs']
ifs = {r[0]: r for r in s['ifs']}
assert ifs['bond0'][1:] == ['5000000', '9000000'], s['ifs']
EOF
# dual WAN: the second WAN (a USB modem here) is sampled too, and named in the sample
echo "wan usb" > "$t/dualwan"; runa sample > "$t/sample-dw.json" 2>/dev/null || true; rm -f "$t/dualwan"
python3 - "$t/sample-dw.json" "$t/sample.json" <<'EOF' && ok "dual WAN: the second WAN's interface is sampled and named; without it, nothing changes" || fail=1
import json, sys
s, one = json.load(open(sys.argv[1])), json.load(open(sys.argv[2]))
ifs = {r[0]: r for r in s['ifs']}
assert s['wan'] == 'eth0' and s['wan2'] == 'usb0' and ifs['usb0'][1:] == ['1234567890', '98765432'], (s['wan2'], s['ifs'])
assert one['wan2'] == '' and 'usb0' not in [r[0] for r in one['ifs']], one['wan2']
EOF
cmp -s "$t/sample.json" "$t/sample2.json" || python3 -c "
import json,sys; a=json.load(open('$t/sample.json')); b=json.load(open('$t/sample2.json'))
for k in ('epoch','sta','up'): a.pop(k,None); b.pop(k,None)
sys.exit(0 if a==b else 1)" && ok "ash and bash-without-builtins agree" || bad "ash and bash give different samples"

# ---- 3 first: no key, no retry loop ---------------------------------------------------------------
cp "$script" "$R/jffs/addons/arteria/arteria.sh"; cp "$asp" "$R/jffs/addons/arteria/arteria.asp"
printf 'INTERVAL=1\nIDLE_STOP=10\n' > "$R/jffs/addons/arteria/config"
# a rename on the page: it saves the router's client list, then asks for the names at once, not in 30 s
rm -f "$W/names.htm"; runi service_event start arterianames
grep -q 'Living room TV' "$W/names.htm" 2>/dev/null && [ ! -f "$R/tmp/arteria/sampler.pid" ] \
	&& ok "service event arterianames: names exported at once, the sampler not started" || { bad "arterianames:"; ls "$W"; fail=1; }
# before a rename, the page asks for the router's client list as it is now, with a token: only digits are taken
chmod 777 "$W"; : > "$t/syslog"
(umask 0; runi service_event start arteriacl12345678)
[ "$(stat -c %a "$W")" = 755 ] && [ "$(stat -c %a "$W/clist.htm")" = 644 ] \
	&& ok "the page's files and their folder: only root can change them, whatever umask the router starts it with" || { bad "permissions:"; ls -la "$W"; }
(umask 0; runi service_event start arterianames99)   # another rename's token: this one's copy stays
[ -f "$W/clist.htm" ] && kept=1 || kept=0
(umask 0; runi service_event start arterianames12345678)
[ $kept = 1 ] && [ ! -e "$W/clist.htm" ] && ok "a saved rename deletes the copy of the client list it read (only its own, by its token)" || { bad "clist.htm after the save:"; ls -l "$W"; }
grep -q "renaming a device on the page: read the router's client list ([0-9]* name(s))" "$t/syslog" \
	&& grep -q "renamed a device on the page: the router's client list has [0-9]* name(s) (before: [0-9]*)" "$t/syslog" \
	&& ! grep -q 'Living room\|02:CC' "$t/syslog" && ok "renames are logged: how many names the router's list has before and after, no names or addresses" \
	|| { bad "rename log:"; cat "$t/syslog"; }
runi service_event start arteriacl12345678
for bad in 'arteriacl' 'arteriacl12x' 'arteriacl1234567890123' 'arteriacl1;reboot'; do runi service_event start "$bad"; done
python3 - "$W/clist.htm" <<'EOF' && ! grep -q '<' "$W/clist.htm" && ok "service event arteriacl<token>: the router's client list now, with the page's token" || { bad "arteriacl:"; cat "$W/clist.htm"; fail=1; }
import json, sys
c = json.load(open(sys.argv[1]))
assert c['tok'] == '12345678' and 'Living room TV>02:CC:00:00:00:05' in c['custom'] and 'Kids "tablet"\\' in c['custom'], c
EOF
runi service_event start arteria
waitfor 10 seq_at_least 2
python3 - "$W/live.htm" <<'EOF' && ok "without the key: node is 'nokey', its clients aren't read" || fail=1
import json, sys
s = json.load(open(sys.argv[1]))
n = s['nodes'][0]
assert n['state'] == 'nokey' and n['c'] == [], n
assert s['seq'] >= 2, s['seq']
EOF
tries=$(cat "$R/tmp/arteria/"node.*.err 2>/dev/null | grep -c 'No auth')   # with no key at all, none is tried
[ "$tries" -le 1 ] && ok "a refused key is tried once, not in a loop ($tries)" || bad "the node was asked $tries times"
runi service_event start arteriastop
waitfor 6 sampler_gone
[ -f "$R/tmp/arteria/sampler.pid" ] && bad "sampler still running after the page closed" || ok "sampler stops when the page closes"
# The page is live from its second sample: on a router that isn't busy that one comes 1 s after the first, however long the
# interval, and the first round's extra work (the ports, starting the node sessions, the names) doesn't slow the ones after it
sed -i 's/^INTERVAL=1$/INTERVAL=3/' "$R/jffs/addons/arteria/config"; rm -f "$W/live.htm" "$W/names.htm"
runi service_event start arteria
s0=""; s1=""; end=$(( $(date +%s%N) / 1000000 + 10000 ))
while [ $(( $(date +%s%N) / 1000000 )) -lt $end ]; do
	q=$(grep -o '"seq":[0-9]*' "$W/live.htm" 2>/dev/null | cut -d: -f2); m=$(( $(date +%s%N) / 1000000 ))
	[ "$q" = 0 ] && [ -z "$s0" ] && s0=$m
	[ "$q" = 1 ] && { s1=$m; break; }
	sleep 0.05
done
waitfor 12 seq_at_least 3
gap=$(( ${s1:-99999} - ${s0:-0} ))
if [ -n "$s0" ] && [ "$gap" -lt 1900 ] && grep -q '"interval":3' "$W/live.htm" && [ -s "$W/names.htm" ]; then
	ok "start: the second sample comes $gap ms after the first, then every 3 s as set; the names are written meanwhile"
else bad "start: the second sample came $gap ms after the first (${s0:-no first sample seen})"; grep -o '"seq":[0-9]*,\|"interval":[0-9]*' "$W/live.htm"; ls "$W"; fi
# The page closes just after a sample: the sampler stops at once, not after its 3 s pause before the next one
waitfor 5 seq_at_least 4; t_stop=$(date +%s%N); runi service_event start arteriastop
waitfor 6 sampler_gone; ms_stop=$(( ($(date +%s%N) - t_stop) / 1000000 ))
[ ! -f "$R/tmp/arteria/sampler.pid" ] && [ "$ms_stop" -lt 1500 ] && ok "the sampler stops at once when the page closes ($ms_stop ms, not after its 3 s pause)" \
	|| bad "the sampler took $ms_stop ms to stop after the page closed (it should not finish its 3 s pause first)"
# The page closes and opens again at once (a reload) while a sample is being taken (held in the radios' list until the
# page is back): the sampler that was told to stop sees the page back, and goes on. It stopped after that sample, and the page
# waited for its next heartbeat.
mv "$B/wl" "$B/wl.real"
printf '#!%s sh\ncase "$*" in *assoclist*) if [ -f %s/hold ]; then touch %s/inwl; while [ -f %s/hold ]; do sleep 0.1; done; fi ;; esac\nexec %s/wl.real "$@"\n' \
	"$bb" "$t" "$t" "$t" "$B" > "$B/wl"; chmod +x "$B/wl"
runi service_event start arteria; waitfor 12 seq_at_least 2
rm -f "$t/inwl"; touch "$t/hold"; waitfor 10 test -f "$t/inwl"   # a sample is under way
runi service_event start arteriastop; sleep 0.3; runi service_event start arteria
rm -f "$W/live.htm" "$t/hold"; waitfor 6 test -f "$W/live.htm"   # that sample ends
s=$(grep -o '"seq":[0-9]*' "$W/live.htm" 2>/dev/null | cut -d: -f2); waitfor 8 seq_at_least $((${s:-0} + 1))
if [ -n "$s" ] && seq_at_least $((s + 1)) && [ -f "$R/tmp/arteria/sampler.pid" ]; then ok "a page closed and opened again during a sample (a reload) keeps the sampler going"
else bad "after a reload during a sample, sampling stopped (seq ${s:-none}, now $(grep -o '"seq":[0-9]*' "$W/live.htm" 2>/dev/null))"; fi
runi service_event start arteriastop; waitfor 6 sampler_gone
mv "$B/wl.real" "$B/wl"
sed -i 's/^INTERVAL=3$/INTERVAL=1/' "$R/jffs/addons/arteria/config"

# ---- 2: with the key: the node's clients over the session ------------------------------------------
printf 'key\n' > "$R/jffs/addons/arteria/node_key"
runi service_event start arteria
node_read() { grep -q '"state":"ok"' "$W/live.htm" 2>/dev/null && grep -q '02:CC:00:00:00:13' "$W/live.htm" && [ -s "$W/names.htm" ]; }
waitfor 12 node_read
python3 - "$W/live.htm" "$W/names.htm" <<'EOF' && ok "sampler: node clients read over SSH, names exported" || fail=1
import json, sys
s = json.load(open(sys.argv[1]))
n = s['nodes'][0]
assert n['state'] == 'ok', n
c = {r[2]: r for r in n['c']}
assert set(c) >= {'02:CC:00:00:00:11', '02:CC:00:00:00:12', '02:CC:00:00:00:13'}, c
assert c['02:CC:00:00:00:12'][0] == 'wl1.1' and c['02:CC:00:00:00:12'][1] == '5', c
assert c['02:CC:00:00:00:12'][13:] == ['3C:00:5E:00:53:12'] and len(c['02:CC:00:00:00:13']) == 13, c   # a multi-link device's own address, on a node too
assert n['u'] == [['eth2', '7340032', '1048576']], n['u']   # its uplink's own counters, read in the same round
w = {r[0]: r for r in n['w']}   # its wired ports: its LAN port, with its counters; its WAN port, down (a Wi-Fi backhaul)
assert w['eth3'] == ['eth3', 1, 1000, '524288', '3145728'] and w['eth0'][1] == 0 and set(w) == {'eth0', 'eth3', 'eth4'}, n['w']
assert w['eth4'] == ['eth4', 1, 100, '65536', '131072'], n['w']   # a LAN port given to a VLAN: in that VLAN's bridge alone
# the device on its LAN port, and the TV on the VLAN's; the router and its devices are behind its uplink; a phone on the VLAN's Wi-Fi isn't wired
assert n['m'] == [['eth3', '02:CC:00:00:00:31'], ['eth4', '02:CC:00:00:00:33']], n['m']
# what its bridges learned on the Wi-Fi it serves: a device on wl0.1, the phone on the VLAN's Wi-Fi (wl0.1.53); never the router
# or its device behind its uplink (its 5 GHz radio's own interface, on a Wi-Fi backhaul), nor a wired one
assert n['a'] == ['02:CC:00:00:00:11', '02:CC:00:00:00:34'], n['a']
assert ['wl1.1', 'Guest <net> \\1', 0] in n['n'] and ['eth1', 'Home "net"', 1] in n['n'] and ['wl0.1', 'Home "net"', 0] in n['n'] and len(n['n']) == 3, n['n']
assert c['02:CC:00:00:00:11'][1] == '2.4', c
assert float(n['up']) > 0, n['up']
names = json.load(open(sys.argv[2]))
assert 'Living room TV>02:CC:00:00:00:05' in names['custom'], names['custom']
assert 'Kids "tablet"\\' in names['custom'], names['custom']
assert 'Pixel-8' in names['leases'], names['leases']
assert names['nmp']['02:CC:00:00:00:03']['vendor'] == 'Apple'
assert '02:10:00:00:00:80' in names['cl']
# Details: the Wi-Fi standard, streams and width per client, on the router and the node; null where the driver says nothing
r = {x[2]: x for x in s['sta']}
assert r['02:CC:00:00:00:03'][10:13] == ['ax', 2, 80], r['02:CC:00:00:00:03']
assert c['02:CC:00:00:00:12'][10:13] == ['ax', 2, 80], c['02:CC:00:00:00:12']
assert c['02:CC:00:00:00:13'][10:13] == [None, None, None], c['02:CC:00:00:00:13']
assert names['fixed'] == '<02:CC:00:00:00:04>192.168.50.20>>', names['fixed']
assert names['arp'] == '02:cc:00:00:00:01 192.168.50.30|', names['arp']
assert names['n6'] == '02:cc:00:00:00:12 2001:db8::12|02:cc:00:00:00:12 fe80::12|', names['n6']
EOF
grep -q '<' "$W/live.htm" "$W/names.htm" && bad "a raw '<' reached the page's data (httpd would run it as a template)" || ok "no raw '<' in the data files"
sessions() { grep -c '^node-script N=[0-9][0-9]' "$t/dbclient.cmds" 2>/dev/null || echo 0; }   # a page's session (a round is N=1)
[ "$(sessions)" = 1 ] && ok "one SSH session per node" || bad "SSH sessions: $(sessions)"
grep -q -- "-p 2222 .*admin@192.168.50.10 # arteria node script" "$t/dbclient.args" && ok "the session uses the router's SSH port and admin name, and sends the node script as its command" || { bad "SSH arguments:"; cat "$t/dbclient.args"; }
# a node's SSH server refuses a longer command than 9000 bytes (Dropbear); the router's own addresses are in it too, 18 bytes each
nsz=$(wc -c < "$R/tmp/arteria/node.sh" 2>/dev/null || echo 99999); { [ "$nsz" -lt 7000 ] && ! sed 1d "$R/tmp/arteria/node.sh" | grep -q '^[[:space:]]*#\|   # '; } \
	&& ok "the script sent to a node stays short ($nsz bytes), without its comments" || bad "the node script: $nsz bytes, or comments left in it"
python3 - "$W/live.htm" <<'EOF' && ok "a node's uplink (its Wi-Fi backhaul to the router) isn't read as one of its devices' interfaces" || fail=1
import json, sys
c = json.load(open(sys.argv[1]))['nodes'][0]['c']
assert c and not [r for r in c if r[0] == 'eth2'], c
EOF
grep -- " -i " "$t/dbclient.args" | grep -qv -- "-o BatchMode=yes" && { bad "a key login without BatchMode (dbclient could ask for a password):"; cat "$t/dbclient.args"; } || ok "key logins never offer a password (BatchMode)"
runi service_event start arteriastop
# no session left: neither the stand-in dbclient nor the node side it runs
waitfor 6 no_session
no_session && ok "node session ends with the sampler" || { bad "the node session outlived the page:"; pgrep -af "$B/dbclient"; }
rm -rf "$R/tmp/arteria" "$W"
# A node on an Ethernet backhaul, in a page's session: the port it learned the router's address on is its uplink, sent with the
# uplink rows (its own count of its backhaul, for when several nodes are behind one of the router's ports), not as a wired port
echo 1 > "$t/node-sys/class/net/eth0/carrier"; echo 1000 > "$t/node-sys/class/net/eth0/speed"; touch "$t/node-wired"
runi service_event start arteria
waitfor 12 node_read
python3 - "$W/live.htm" <<'EOF' && ok "a node on an Ethernet backhaul sends its wired uplink's own counters, and its LAN port's device" || fail=1
import json, sys
n = json.load(open(sys.argv[1]))['nodes'][0]
assert n['state'] == 'ok', n['state']
assert n['u'] == [['eth0', '8000', '9000']], n['u']
assert n['m'] == [['eth3', '02:CC:00:00:00:31'], ['eth4', '02:CC:00:00:00:33']] and [r[0] for r in n['w']] == ['eth3', 'eth4'], (n['m'], n['w'])
EOF
runi service_event start arteriastop; waitfor 6 sampler_gone; waitfor 6 no_session
rm -f "$t/node-wired"; echo 0 > "$t/node-sys/class/net/eth0/carrier"; echo -1 > "$t/node-sys/class/net/eth0/speed"; rm -rf "$R/tmp/arteria" "$W"

# A hostile node: rows with bad fields, markup, junk on stderr, and a flood. Only valid rows reach the page,
# the files stay small (the session is cut at about 1 MB, then trimmed), and the sample is still valid JSON.
cat > "$t/node-hostile" <<'EOF'
i=0
while [ $i -lt 40 ]; do
	printf '#B 1234.5\n'
	printf 'S eth1;reboot 5 02:CC:00:00:00:41 1 2 -50 100 100 10 0 ax 2 80\n'
	printf 'S wl1.1 5 "><img/src=x> 1 2 -50 100 100 10 0 ax 2 80\n'
	printf 'S wl1.1 5 02:CC:00:00:00:42 1e999 "x" -50<b> 100 100 10 0 ax 2 80\n'
	printf 'S wl1.1 5 02:CC:00:00:00:43 1000 2000 -50 100 100 10 0 ax 2 80 "],<b>:aa:bb:cc:d\n'
	printf 'S wl1.1 5 02:CC:00:00:00:44 1000 2000 -50 100 100 10 0 be 2 160 00:00:00:00:00:00\n'
	printf '#E\n'
	echo 'junk on stderr <script>' >&2
	[ $i -eq 1 ] && head -c 3000000 /dev/zero | tr '\0' 'x'
	i=$((i + 1)); sleep 1
done
EOF
runi service_event start arteria
big=0; for i in $(seq 45); do   # the largest the node's files get while it floods
	n=$(ls -l "$R"/tmp/arteria/node.* 2>/dev/null | awk '$5 > 1100000 { n++ } END { print n + 0 }'); [ "$n" -gt "$big" ] && big=$n; sleep 0.1
done
if python3 - "$W/live.htm" <<'EOF' && [ "$big" = 0 ] && ! grep -q '<' "$W/live.htm"; then ok "a hostile node: only valid rows and fields reach the page, its output stays bounded"
import json, sys
s = json.load(open(sys.argv[1]))
c = s['nodes'][0]['c']
assert [r[2] for r in c] == ['02:CC:00:00:00:42', '02:CC:00:00:00:43', '02:CC:00:00:00:44'] and all(len(r) == 13 for r in c), c   # a bad interface or MAC: the row is dropped; a bad own address: that field is
assert c[0][3:6] == [None, None, None] and c[1][3:6] == ['1000', '2000', -50], c   # a bad number: that field is null
EOF
else bad "hostile node ($big big files):"; ls -l "$R"/tmp/arteria/; python3 -c "import json,sys; print(json.load(open(sys.argv[1]))[\"nodes\"])" "$W/live.htm"; cat "$R"/tmp/arteria/node.*.last; fi
runi service_event start arteriastop
waitfor 6 sampler_gone; waitfor 6 no_session
printf 'printf "#B 1\\n#E\\n#B 99999999999999999999\\n#E\\n"\nexec sleep 30\n' > "$t/node-hostile"
rm -rf "$R/tmp/arteria" "$W"; runi service_event start arteria
node_ok() { grep -q '"state":"ok"' "$W/live.htm" 2>/dev/null; }
waitfor 10 node_ok
node_ok && ok "a node whose uptimes make no sense still counts as answering (its pace is capped)" || { bad "a node with absurd uptimes:"; grep -o '"nodes":.*' "$W/live.htm" | head -c 300; echo; }
runi service_event start arteriastop
waitfor 6 sampler_gone; waitfor 6 no_session
rm -f "$t/node-hostile"; rm -rf "$R/tmp/arteria" "$W"

# nodes test: key login, then one round of the page's own node script: how many devices, how long. A node where that
# round fails (the session drops) says so, with addresses and user names taken out of the message.
run nodes test > "$t/nt.out" 2>&1 || true
grep -q "key login OK (Arteria's key), reads [0-9][0-9]* device(s), one round takes about [0-9][0-9]* s; 2 more on its wired ports$" "$t/nt.out" \
	&& ok "nodes test: key login, then the node's devices read by the page's own script (and the ones on its LAN ports), with the time it takes" \
	|| { bad "nodes test:"; cat "$t/nt.out"; }
printf 'echo "dbclient: Connection to admin@192.168.50.10:2222 exited: Remote closed the connection" >&2\nexit 1\n' > "$t/node-hostile"
run nodes test > "$t/nt.out" 2>&1 || true; rm -f "$t/node-hostile"
grep -q "key login OK (Arteria's key), reading its devices failed: dbclient: Connection to user@IP:2222 exited: Remote closed the connection" "$t/nt.out" \
	&& ok "nodes test: a node whose session breaks says why, without its address or user name" \
	|| { bad "nodes test, broken session:"; cat "$t/nt.out"; }
# one that breaks after a round's port lines, with nothing on stderr: none of the script's own lines (X: its wired uplink) is taken
# for what the session said
printf 'echo "#B 1"\necho "L eth3 1 1000"\necho "X eth0"\nexit 1\n' > "$t/node-hostile"
run nodes test > "$t/nt.out" 2>&1 || true; rm -f "$t/node-hostile"
grep -q "key login OK (Arteria's key), reading its devices failed$" "$t/nt.out" \
	&& ok "nodes test: a session that breaks after its port lines isn't reported with one of them as the reason" \
	|| { bad "nodes test, broken after the port lines:"; cat "$t/nt.out"; }
# A node that joins both radios' uplinks into one interface, dpsta (an RP-AX56): each packet is counted on dpsta and on its radio,
# so its uplink is dpsta alone, or its backhaul reads double
touch "$t/node-dpsta" "$t/node-tee"; run nodes test > "$t/nt.out" 2>&1 || true; rm -f "$t/node-dpsta" "$t/node-tee"
if grep -q "reads 3 device(s), one round takes about [0-9]* s; 2 more on its wired ports$" "$t/nt.out" && [ "$(grep '^U ' "$t/node-last.out")" = "U dpsta 7340131 1048675" ]; then
	ok "a node whose radios' uplinks are joined into one interface (dpsta) counts its uplink once, on dpsta"
else bad "a node with dpsta:"; cat "$t/nt.out" "$t/node-last.out"; fi
# A node on an Ethernet backhaul (an RT-AC86U, a ZenWiFi XD6): its firmware still names its radios' own interfaces as possible
# uplinks, but they are access points with the node's devices on them. They're read, and none of them is reported as the uplink.
echo 1 > "$t/node-sys/class/net/eth0/carrier"; echo 1000 > "$t/node-sys/class/net/eth0/speed"
touch "$t/node-wired" "$t/node-tee"; run nodes test > "$t/nt.out" 2>&1 || true; rm -f "$t/node-wired" "$t/node-tee"
echo 0 > "$t/node-sys/class/net/eth0/carrier"; echo -1 > "$t/node-sys/class/net/eth0/speed"
if grep -q "reads 5 device(s), one round takes about [0-9]* s; 2 more on its wired ports$" "$t/nt.out" && grep -q '^#E' "$t/node-last.out" && ! grep -q '^U ' "$t/node-last.out"; then
	ok "nodes test: a node on an Ethernet backhaul reads the devices on its radios, which its firmware names as possible uplinks"
else bad "nodes test, a node on an Ethernet backhaul:"; cat "$t/nt.out" "$t/node-last.out"; fi
# Its uplink there is its WAN port, where its bridge learned the router's address: that port isn't read as one with devices on it,
# but named as its uplink, and its counters are the node's own count of its backhaul
if grep -q '^L eth3 1 1000$' "$t/node-last.out" && grep -q '^M eth3 02:CC:00:00:00:31$' "$t/node-last.out" && ! grep -q '^[LM] eth0' "$t/node-last.out" \
	&& [ "$(grep -c '^M ' "$t/node-last.out")" = 2 ] && grep -q '^M eth4 02:CC:00:00:00:33$' "$t/node-last.out" \
	&& [ "$(grep -c '^X ' "$t/node-last.out")" = 1 ] && grep -q '^X eth0$' "$t/node-last.out" && grep -q '^C eth0 8000 9000$' "$t/node-last.out" \
	&& [ "$(grep '^A ' "$t/node-last.out" | tr '\n' ' ')" = "A 02:CC:00:00:00:11 A 02:CC:00:00:00:34 " ]; then
	ok "a node on an Ethernet backhaul: its LAN ports' devices are read (one on a VLAN's port); the port leading to the router (with the router's address, on its VLAN too) is its uplink; its Wi-Fi's addresses are sent apart"
else bad "a node's wired ports on an Ethernet backhaul:"; grep '^[LCMXA] ' "$t/node-last.out"; fi
# A node whose radios are named wl0 and wl1, on a Wi-Fi backhaul: its 5 GHz radio's own interface wl1 is its uplink (psr), and
# it serves wl0, wl0.1 and wl1.1. Its bridge learned the router and the router's NAS on wl1 (as it learns everything upstream),
# a phone on wl1.1, a PC on its LAN port. The phone is sent as one of its Wi-Fi's addresses; the router's NAS never is (wl1 isn't
# a network it serves, though wl1.1 less its last part reads "wl1"): it would vanish from the router's port.
cp "$N/nvram" "$t/nvram.keep"; cp "$N/brctl" "$t/brctl.keep"; cp "$F/node-assoc" "$t/assoc.keep"
cat > "$N/nvram" <<EON
#!$bb sh
case "\$1 \$2" in 'get sshd_authkeys') cat "$t/node-authkeys" 2>/dev/null; exit 0 ;; esac
case "\$2" in wl0_ifname) echo wl0 ;; wl1_ifname) echo wl1 ;; wl0_vifs) echo wl0.1 ;; wl1_vifs) echo wl1.1 ;; wl0_nband) echo 2 ;; wl1_nband) echo 1 ;;
	wl1_mode) echo psr ;; sta_phy_ifnames) echo wl1 ;; lan_ifnames) echo "eth3 wl0 wl1 wl0.1 wl1.1" ;; wan_ifnames) echo eth0 ;;
	wl0_ssid|wl1_ssid|wl0.1_ssid|wl1.1_ssid) echo Home ;; esac
EON
cat > "$N/brctl" <<EON
#!$bb sh
case "\$1 \$2" in
	'showstp br0') printf 'br0\n bridge id\neth3 (2)\n port id\nwl0 (3)\nwl1 (4)\nwl0.1 (5)\nwl1.1 (6)\n' ;;
	'showmacs br0') printf 'port no\tmac addr\t\tis local?\tageing timer\n  4\t00:00:5e:00:53:fc\tno\t\t   0.10\n  4\t02:cc:00:00:00:09\tno\t\t   0.30\n  6\t02:cc:00:00:00:12\tno\t\t   0.50\n  2\t02:cc:00:00:00:31\tno\t\t   1.20\n' ;;
esac
exit 0
EON
chmod +x "$N/nvram" "$N/brctl"; printf 'wl1.1 02:CC:00:00:00:12 5000000 60000\n' > "$F/node-assoc"
touch "$t/node-tee"; run nodes test > "$t/nt.out" 2>&1 || true; rm -f "$t/node-tee"
cp "$t/nvram.keep" "$N/nvram"; cp "$t/brctl.keep" "$N/brctl"; cp "$t/assoc.keep" "$F/node-assoc"
if grep -q '^#E' "$t/node-last.out" && [ "$(grep '^A ' "$t/node-last.out" | tr '\n' ' ')" = "A 02:CC:00:00:00:12 " ]; then
	ok "a node whose uplink is a Wi-Fi interface named like the network it serves (wl1, wl1.1): only that network's devices are its own"
else bad "a node's Wi-Fi addresses with its uplink on wl1:"; grep '^[AMXL] ' "$t/node-last.out"; cat "$t/nt.out"; fi
# A node with a NAS on two of its LAN ports, bonded: its bridge has the bond in their place, and the bond is read as one port,
# with the NAS on it (the node read nothing there, and the NAS showed beside the node on the router's port)
nsys=$t/node-sys/class/net; mv "$nsys/eth3/brport" "$nsys/eth3/brport.off"; mkdir -p "$nsys/bond0/brport" "$nsys/eth3/bonding_slave"
echo 1 > "$nsys/bond0/carrier"; echo 2000 > "$nsys/bond0/speed"; cp "$t/node-proc/net/dev" "$t/node-dev.before"
printf '  bond0: 524288 400 0 0 0 0 0 0 3145728 2100 0 0 0 0 0 0\n' >> "$t/node-proc/net/dev"
touch "$t/node-bond" "$t/node-tee"; run nodes test > "$t/nt.out" 2>&1 || true; rm -f "$t/node-bond" "$t/node-tee"
rm -rf "$nsys/bond0" "$nsys/eth3/bonding_slave"; mv "$nsys/eth3/brport.off" "$nsys/eth3/brport"; cp "$t/node-dev.before" "$t/node-proc/net/dev"
if grep -q '^L bond0 1 2000$' "$t/node-last.out" && grep -q '^M bond0 02:CC:00:00:00:31$' "$t/node-last.out" && grep -q '^C bond0 524288 3145728$' "$t/node-last.out" \
	&& ! grep -q '^[LCM] eth3 ' "$t/node-last.out"; then   # its port (eth3, also on a VLAN's bridge here) isn't read beside it
	ok "a node's bonded LAN ports (a NAS on two of them) are read as one port, the bond, with the NAS on it"
else bad "a node with a bond:"; grep '^[LCMX] ' "$t/node-last.out"; fi
# A node whose firmware names the interfaces its devices are on as possible uplinks: it reads 0 devices, and nodes test says
# which interfaces it read and skipped, with the devices on each (interface names only)
touch "$t/node-all-listed" "$t/node-not-ap"; run nodes test > "$t/nt.out" 2>&1 || true; rm -f "$t/node-all-listed" "$t/node-not-ap"
grep -q "reads 0 device(s), one round takes about [0-9]* s (devices on each interface it reads: none; on each it skips as the uplink: eth1 (psr mode, its uplink), wl0.1 1, eth2 1, wl1.1 2); 2 more on its wired ports$" "$t/nt.out" \
	&& ! grep -Eqi '([0-9A-F]{2}:){5}' "$t/nt.out" \
	&& ok "nodes test: a node that reads 0 devices names the interfaces it read and skipped as the uplink, with the devices on each" \
	|| { bad "nodes test, a node that reads 0 devices:"; cat "$t/nt.out"; }
touch "$t/node-cut-crash"; rm -f "$R/tmp/arteria/node-trace.txt"; run nodes test > "$t/nt.out" 2>&1 || true; rm -f "$t/node-cut-crash"
tr="$R/tmp/arteria/node-trace.txt"
grep -q "something on the node crashed running: cut .* (what it ran is in .*/node-trace.txt, without addresses)$" "$t/nt.out" \
	&& grep -q '^+ cut ' "$tr" && grep -q 'Segmentation fault' "$tr" && ! grep -qi '02:CC\|192\.168' "$tr" && ! grep -q 'Home\|Guest' "$tr" \
	&& ok "nodes test: when something crashes on the node, what it ran is saved, without addresses or network names" || { bad "nodes test, a crash on the node:"; cat "$t/nt.out"; head -n 20 "$tr" 2>/dev/null; }
printf 'echo "#B 1"\necho "Segmentation fault" >&2\nexit 139\n' > "$t/node-hostile"
rm -rf "$R/tmp/arteria" "$W"; runi service_event start arteria
node_crash() { grep -q '"state":"crash"' "$W/live.htm" 2>/dev/null; }
waitfor 10 node_crash
node_crash && ok "a node where something crashes shows as 'crash', not 'not answering'" || { bad "node crash state:"; grep -o '"nodes":.*' "$W/live.htm" | head -c 300; echo; }
runi service_event start arteriastop; waitfor 6 sampler_gone; waitfor 6 no_session; rm -f "$t/node-hostile"; rm -rf "$R/tmp/arteria" "$W"
run debug > "$t/debug2.out" 2>&1 || true
grep -q 'state=(page closed)' "$t/debug2.out" && ! grep -q '192\.168\.' "$t/debug2.out" \
	&& ok "debug: no node state while the page is closed (it would read 'down')" || { bad "debug, nodes:"; grep -A2 '^Nodes' "$t/debug2.out"; }

# Which nodes: the router's AiMesh list, never the router itself. Saving a setting empties that list for minutes while
# the nodes stay online: nodes then says so, rather than "no nodes".
run nodes > "$t/nodes.out" 2>&1
[ "$(grep -c 'Hall (RP-AX56, 192.168.50.10)' "$t/nodes.out")" = 1 ] && ! grep -q '192.168.50.1)\|GT6' "$t/nodes.out" \
	&& ok "nodes: the AiMesh node once, with its name, model and address; not the router, nor an old entry outside the LAN" || { bad "nodes:"; cat "$t/nodes.out"; }
touch "$t/no-device-list"; run nodes > "$t/nodes.out" 2>&1
grep -q "AiMesh lists 1 node(s), but none is in the router's current AiMesh list" "$t/nodes.out" \
	&& ok "nodes: while a settings save has emptied the AiMesh list, says the node will come back, not 'no nodes'" \
	|| { bad "nodes with the AiMesh list emptied:"; cat "$t/nodes.out"; }
rm -f "$t/no-device-list"

# nodekey print: one line to paste on a node, which adds the key once and keeps the keys already there
line=$(run nodekey print 2>&1 | grep "^k='ssh-")
mkdir -p "$t/nk"; printf 'ssh-ed25519 AAAAown me@laptop' > "$t/nk/store"
printf '#!%s sh\ncase "$1" in get) cat "%s/nk/store" ;; set) printf "%%s" "${2#sshd_authkeys=}" > "%s/nk/store" ;; esac\n' "$bb" "$t" "$t" > "$t/nk/nvram"
printf '#!%s sh\nexit 0\n' "$bb" > "$t/nk/service"; chmod +x "$t/nk/nvram" "$t/nk/service"
if [ -n "$line" ] && PATH="$t/nk:$B" "$bb" sh -c "$line" > /dev/null && PATH="$t/nk:$B" "$bb" sh -c "$line" | grep -q 'already has' \
	&& [ "$(grep -c '' "$t/nk/store")" = 2 ] && grep -q '^ssh-ed25519 AAAAown me@laptop$' "$t/nk/store" && grep -q 'AAAAC3NzaC1lZDI1NTE5AAAAITEST arteria$' "$t/nk/store"; then
	ok "nodekey print: a one-line command that adds the key once and keeps the node's own keys"
else bad "nodekey print:"; printf '%s\n' "$line"; cat "$t/nk/store"; fi

# nodekey, at a terminal (a pty): the node's pinned identity is only replaced when the person says so, and
# no password goes to a node whose identity changed until then
mkdir -p "$R/jffs/addons/arteria/.ssh"; echo "192.168.50.10 ssh-ed25519 OLDKEY" > "$R/jffs/addons/arteria/.ssh/known_hosts"
echo NEWKEY > "$t/node-identity"; rm -f "$R/jffs/addons/arteria/node_key" "$t/dbclient.pw"
cat > "$t/term.py" <<'EOF'
import os, pty, sys, select, time
pid, fd = pty.fork()
if pid == 0:
    os.execv(sys.argv[1], [sys.argv[1], 'ash', sys.argv[2], 'nodekey'])
out = b''; sent = False; end = time.time() + 40
while time.time() < end:
    r, _, _ = select.select([fd], [], [], 0.5)
    if not r: continue
    try: d = os.read(fd, 4096)
    except OSError: break
    if not d: break
    out += d
    if not sent and b'(y/n)' in out: os.write(fd, sys.argv[3].encode() + b'\n'); sent = True
sys.stdout.write(out.decode('utf-8', 'replace'))
EOF
py=$(command -v python3)
nk() { AR_ROOT="$R" AR_PROC="$t/proc" AR_SYS="$t/sys" AR_SSHD_WAIT=0 PATH="$B" "$py" "$t/term.py" "$bb" "$inst" "$1" 2>&1 || true; }   # answer
if "$py" -c 'import pty' 2>/dev/null; then
	nk n > "$t/nk-n.out"
	if grep -q "Trust the new identity" "$t/nk-n.out" && grep -q "OLDKEY" "$R/jffs/addons/arteria/.ssh/known_hosts" && [ ! -f "$t/dbclient.pw" ]; then
		ok "nodekey: a changed node identity is kept, and no password is sent, when the answer is no"
	else bad "nodekey with a changed identity, answer n:"; cat "$t/nk-n.out"; fi
	nk y > "$t/nk-y.out"
	if grep -q "Key added" "$t/nk-y.out" && grep -q "Key login works" "$t/nk-y.out" && grep -q "NEWKEY" "$R/jffs/addons/arteria/.ssh/known_hosts" \
		&& ! grep -q "OLDKEY" "$R/jffs/addons/arteria/.ssh/known_hosts" && [ "$(grep -c . "$t/dbclient.pw")" = 1 ]; then
		ok "nodekey: after a yes the new identity is pinned and the key is added with one password login"
	else bad "nodekey with a changed identity, answer y:"; cat "$t/nk-y.out"; fi
	[ -s "$R/jffs/addons/arteria/node_key" ] && ! ls "$R/jffs/addons/arteria/" | grep -q '\.new' \
		&& ok "nodekey: a new key leaves no temporary files behind (newer dropbearkey writes a .pub next to it)" || { bad "files left by a new key:"; ls "$R/jffs/addons/arteria/"; }
	# first contact: nothing pinned yet, so nodekey shows what answered and asks before any password is sent
	rm -rf "$R/jffs/addons/arteria/.ssh" "$t/dbclient.pw" "$t/node-authkeys"; echo FIRSTKEY > "$t/node-identity"
	nk n > "$t/nk-first-n.out"
	if grep -q "hasn't connected to 192.168.50.10 before" "$t/nk-first-n.out" && grep -q "SHA256:FIRSTKEY" "$t/nk-first-n.out" \
		&& [ ! -f "$t/dbclient.pw" ] && ! grep -q FIRSTKEY "$R/jffs/addons/arteria/.ssh/known_hosts" 2>/dev/null; then
		ok "nodekey: a node seen for the first time shows its fingerprint, and no password is sent when the answer is no"
	else bad "nodekey, first contact, answer n:"; cat "$t/nk-first-n.out"; fi
	nk y > "$t/nk-first-y.out"
	if grep -q "Key login works" "$t/nk-first-y.out" && grep -q "FIRSTKEY" "$R/jffs/addons/arteria/.ssh/known_hosts" && [ "$(grep -c . "$t/dbclient.pw")" = 1 ]; then
		ok "nodekey: after a yes the first identity is pinned and the key is added with one password login"
	else bad "nodekey, first contact, answer y:"; cat "$t/nk-first-y.out"; fi
	# a node that already got the key from an AiMesh sync: trusted, then the key works, no password at all
	rm -rf "$R/jffs/addons/arteria/.ssh" "$t/dbclient.pw"; echo SYNCEDKEY > "$t/node-identity"
	nk y > "$t/nk-synced.out"
	if grep -q "Key login works" "$t/nk-synced.out" && grep -q SYNCEDKEY "$R/jffs/addons/arteria/.ssh/known_hosts" && [ ! -f "$t/dbclient.pw" ]; then
		ok "nodekey: a node that already has the key (an AiMesh sync) is trusted with no password at all"
	else bad "nodekey, node already has the key:"; cat "$t/nk-synced.out"; fi
	[ "$(grep -c 'AAAAC3NzaC1lZDI1NTE5AAAAITEST arteria' "$t/router-authkeys" 2>/dev/null)" = 1 ] \
		&& ok "nodekey keeps the key in the router's own list too, once (AiMesh copies that list to the nodes)" || { bad "router's key list:"; cat "$t/router-authkeys"; }
	# the key works, but the node's own list (nvram) doesn't have it: nodekey adds it there with the key, no password
	rm -f "$t/node-identity" "$t/dbclient.pw"; : > "$t/node-authkeys"
	nk y > "$t/nk-keep.out"; nk y > "$t/nk-keep2.out"
	if grep -q "Already has the key" "$t/nk-keep.out" && grep -q "node's own key list too" "$t/nk-keep.out" && ! grep -q "own key list" "$t/nk-keep2.out" \
		&& [ "$(grep -c 'AAAAC3NzaC1lZDI1NTE5AAAAITEST arteria' "$t/node-authkeys")" = 1 ] && [ ! -f "$t/dbclient.pw" ]; then
		ok "nodekey: a node that takes the key but doesn't list it gets it in its own list, once, with no password"
	else bad "nodekey, key works but the node doesn't list it:"; cat "$t/nk-keep.out" "$t/nk-keep2.out"; cat "$t/node-authkeys"; fi
	# password login off on the router (and so on the nodes): no password is asked for; the key waits in the router's
	# list for the next AiMesh sync, and nodekey says how to start one
	rm -rf "$R/jffs/addons/arteria/.ssh" "$t/dbclient.pw"; echo PASSKEY > "$t/node-identity"; : > "$t/node-authkeys"; echo 0 > "$t/sshd-pass"
	nk y > "$t/nk-nopass.out"; rm -f "$t/sshd-pass"
	if grep -q "Password login over SSH is off on the router" "$t/nk-nopass.out" && grep -q "reboot it" "$t/nk-nopass.out" && grep -q "nodes test" "$t/nk-nopass.out" \
		&& [ ! -f "$t/dbclient.pw" ] && grep -q 'AAAAC3NzaC1lZDI1NTE5AAAAITEST arteria' "$t/router-authkeys"; then
		ok "nodekey with password login off: no password asked, the key waits in the router's list, and it says to reboot the node"
	else bad "nodekey with password login off:"; cat "$t/nk-nopass.out"; fi
	# A router already set up for passwordless logins to its nodes (the forum's guide, the Wireless Report addon): root's
	# own key (~/.ssh/id_dropbear) opens the node, and root's known_hosts pins it. nodekey finds that, adds nothing, asks nothing.
	rm -rf "$R/jffs/addons/arteria/.ssh" "$t/dbclient.pw"; : > "$t/node-authkeys"; cp "$t/router-authkeys" "$t/rk.before"
	mkdir -p "$R/tmp/home/root/.ssh"; echo userkey > "$R/tmp/home/root/.ssh/id_dropbear"; echo USERPIN > "$t/node-identity"; touch "$t/node-accepts-user"
	echo "192.168.50.10 ssh-ed25519 USERPIN" > "$R/tmp/home/root/.ssh/known_hosts"
	nk y > "$t/nk-user.out"
	if grep -q "Key login works with /tmp/home/root/.ssh/id_dropbear, the key root on this router already uses for the nodes: nothing to add" "$t/nk-user.out" \
		&& grep -q "Trusted its SSH identity as root on this router already does" "$t/nk-user.out" && ! grep -q "(y/n)" "$t/nk-user.out" \
		&& [ ! -f "$t/dbclient.pw" ] && cmp -s "$t/router-authkeys" "$t/rk.before" && [ ! -s "$t/node-authkeys" ]; then
		ok "nodekey on a router with passwordless logins to its nodes: uses root's key and pin, adds and asks nothing"
	else bad "nodekey with root's own key:"; cat "$t/nk-user.out"; fi
	# root's known_hosts pins the node, but no key opens it: a password would follow, so nodekey forgets the copied pin and
	# asks first, with the fingerprint, as for a node it has never seen. No: no password, nothing pinned.
	rm -rf "$R/jffs/addons/arteria/.ssh" "$t/dbclient.pw" "$t/node-accepts-user"; : > "$t/node-authkeys"
	nk n > "$t/nk-rootpin.out"; touch "$t/node-accepts-user"
	if grep -q "hasn't connected to 192.168.50.10 before" "$t/nk-rootpin.out" && grep -q "SHA256:USERPIN" "$t/nk-rootpin.out" \
		&& [ ! -f "$t/dbclient.pw" ] && ! grep -q USERPIN "$R/jffs/addons/arteria/.ssh/known_hosts" 2>/dev/null; then
		ok "nodekey: a node pinned only in root's known_hosts gets no password until its fingerprint is confirmed"
	else bad "nodekey, root's pin and no working key:"; cat "$t/nk-rootpin.out"; fi
else echo "skip  nodekey at a terminal (python3 has no pty module here)"; fi
# The page's sessions with root's own key: no Arteria key at all, the node pinned only in root's known_hosts
if [ -f "$t/node-accepts-user" ]; then
	rm -rf "$R/jffs/addons/arteria/.ssh" "$R/tmp/arteria"; rm -f "$R/jffs/addons/arteria/node_key"; : > "$t/syslog"
	runi service_event start arteria
	waitfor 12 node_read
	if grep -q '"state":"ok"' "$W/live.htm" && grep -q USERPIN "$R/jffs/addons/arteria/.ssh/known_hosts" && grep -q "trusted node 192.168.50.10's SSH identity as root's own known_hosts does" "$t/syslog"; then
		ok "a router with passwordless logins to its nodes: the page reads them with root's key, nothing to set up"
	else bad "sampler with root's own key:"; head -c 400 "$W/live.htm"; cat "$R"/tmp/arteria/node.*.err; fi
	run status > "$t/st-user.out" 2>&1 || true
	grep -q '^Node access: on, key present' "$t/st-user.out" && ok "status: root's own key counts as the key" || { bad "status with root's key:"; grep '^Node access' "$t/st-user.out"; }
	run nodes test > "$t/nt-user.out" 2>&1 || true
	grep -q 'key login OK (/tmp/home/root/.ssh/id_dropbear), reads' "$t/nt-user.out" && ok "nodes test names the key that works" || { bad "nodes test with root's key:"; cat "$t/nt-user.out"; }
	run debug > "$t/debug-user.out" 2>&1 || true
	grep -q '^Node keys:   /tmp/home/root/.ssh/id_dropbear$' "$t/debug-user.out" && grep -q 'state=ok, a round every [0-9]* s, last output [0-9]* s ago, 4 station(s)' "$t/debug-user.out" \
		&& ok "debug: the node keys, and each node's pace, freshness and devices while the page is open" || { bad "debug, nodes:"; grep -A3 '^Node' "$t/debug-user.out"; }
	runi service_event start arteriastop; waitfor 6 sampler_gone; waitfor 6 no_session
	no_sampler() { ! pgrep -f "$inst sampler" > /dev/null 2>&1; }; waitfor 10 no_sampler   # gone, not only its pid file
	rm -rf "$R/tmp/home" "$t/node-accepts-user" "$R/tmp/arteria" "$W"
fi
# The sampler pins no node by itself (only one root's known_hosts already pins): one seen for the first time is "nokey"
# (run nodekey) and stays unpinned
rm -rf "$R/jffs/addons/arteria/.ssh" "$R/tmp/arteria"; echo FIRSTKEY > "$t/node-identity"; printf 'key\n' > "$R/jffs/addons/arteria/node_key"
runi service_event start arteria
node_tried() { grep -q "trusted hosts" "$R"/tmp/arteria/node.*.err 2>/dev/null && seq_at_least 2; }
waitfor 10 node_tried
if grep -q '"state":"nokey"' "$W/live.htm" 2>/dev/null && ! grep -q FIRSTKEY "$R/jffs/addons/arteria/.ssh/known_hosts" 2>/dev/null; then
	ok "the sampler doesn't pin a node it has never seen: it says to run nodekey"
else bad "sampler and an unknown node:"; grep -o '"nodes":.*' "$W/live.htm" | head -c 300; echo; cat "$R"/tmp/arteria/node.*.err; cat "$R/jffs/addons/arteria/.ssh/known_hosts" 2>/dev/null; ls -la "$R/tmp/home/root/.ssh" 2>&1; fi
runi service_event start arteriastop; waitfor 6 sampler_gone; waitfor 6 no_session
rm -f "$t/node-identity" "$t/dbclient.pw" "$t/node-authkeys"; rm -rf "$R/jffs/addons/arteria/.ssh"; printf 'key\n' > "$R/jffs/addons/arteria/node_key"
rm -rf "$R/tmp/arteria"

# ---- 3: stale pid files never touch someone else's process ----------------------------------------
# The router reuses pids within minutes. A pid file left behind (a sampler or node session that was
# killed) may by then name an unrelated process: it must neither be signalled nor block the sampler.
sleep 300 & other=$!
mkdir -p "$R/tmp/arteria"; echo "$other" > "$R/tmp/arteria/sampler.pid"
runi service_event start arteria
new_sampler() { [ -f "$R/tmp/arteria/sampler.pid" ] && [ "$(cat "$R/tmp/arteria/sampler.pid" 2>/dev/null)" != "$other" ]; }
waitfor 8 new_sampler
[ "$(cat "$R/tmp/arteria/sampler.pid" 2>/dev/null)" != "$other" ] && [ -f "$R/tmp/arteria/sampler.pid" ] \
	&& ok "a stale sampler pid file doesn't keep the sampler from starting" || bad "the sampler didn't start over a stale pid file"
runi service_event start arteriastop
waitfor 6 sampler_gone; waitfor 6 no_session
echo "$other" > "$R/tmp/arteria/sampler.pid"; echo "$other" > "$R/tmp/arteria/node.021000000080.pid"
runi startup > /dev/null 2>&1   # stops the sampler and node sessions, as an update or uninstall does
kill -0 "$other" 2>/dev/null && ok "stale pid files never signal another process" || bad "Arteria killed a process that wasn't its own"
kill "$other" 2>/dev/null; wait "$other" 2>/dev/null || true

# ---- 3a: a firmware call that never ends, and a lock left held -----------------------------------
# The firmware's port map stops answering (a GT-AX11000 Pro with two nodes): the sampler uses the last map it gave and goes
# on, the call is ended, and the system log says so once
hung() { pgrep -f "sleep 601" > /dev/null 2>&1; }
running_sampler() { [ -f "$R/tmp/arteria/sampler.pid" ] && kill -0 "$(cat "$R/tmp/arteria/sampler.pid" 2>/dev/null)" 2>/dev/null; }
touch "$t/rc-hang"; rm -f "$W/live.htm"; : > "$t/syslog"
AR_PS_WAIT=1 runi service_event start arteria
waitfor 10 seq_at_least 2
if seq_at_least 2 && ! hung && [ "$(grep -c "port map ('rc port_status') didn't answer within 1 s" "$t/syslog")" = 1 ] && grep -q '"plab":{"eth' "$W/live.htm"; then
	ok "a firmware port map that never answers: the sampler goes on with the last map it gave, the call is ended, the log says so once"
else bad "port map that never answers (seq $(grep -o '"seq":[0-9]*' "$W/live.htm" 2>/dev/null), hung: $(pgrep -f 'sleep 601' | wc -l)):"; cat "$t/syslog"; fi
runi service_event start arteriastop; waitfor 6 sampler_gone; waitfor 6 no_session
pkill -f "sleep 601" 2>/dev/null || true; rm -f "$t/rc-hang" "$R/tmp/arteria/port_status.slow"
# Something a sampler that's gone left holding its lock (the call above, where nothing ended it): the page's next request
# ends it and sampling starts. A lock just opened (a sampler starting) is left alone
lock_holder() { ( exec "$bb" sh -c 'flock 9; while :; do sleep 1; done' arteria-left 9>"$R/tmp/arteria/sampler.lock" ) & holder=$!; sleep 0.5; }
lock_holder; : > "$t/syslog"
runi service_event start arteria; sleep 1.5
if kill -0 $holder 2>/dev/null && ! running_sampler && grep -q 'another sampler holds' "$R/tmp/arteria/sampler.err"; then
	touch -d '1 minute ago' "$R/tmp/arteria/sampler.lock"
	runi service_event start arteria; waitfor 8 running_sampler
	if ! kill -0 $holder 2>/dev/null && running_sampler && grep -q "ending what a stopped sampler left holding its lock" "$t/syslog"; then
		ok "a lock left held by what a stopped sampler left running: the page's next request ends it, and sampling starts"
	else bad "a lock left held, the page's request (holder $(kill -0 $holder 2>/dev/null && echo alive || echo gone)):"; cat "$t/syslog"; cat "$R/tmp/arteria/sampler.err"; fi
else bad "a lock just opened was taken from its holder, or a sampler ran without it"; cat "$R/tmp/arteria/sampler.err"; fi
kill $holder 2>/dev/null || true; wait $holder 2>/dev/null || true
runi service_event start arteriastop; waitfor 6 sampler_gone; waitfor 6 no_session
# An update or uninstall (stop_all) ends what holds the lock too, not only the sampler whose pid it knows
lock_holder; runi startup > /dev/null 2>&1
kill -0 $holder 2>/dev/null && { bad "stopping Arteria (an update) left something holding the sampler's lock"; kill $holder; } \
	|| ok "stopping Arteria (an update or uninstall) ends whatever holds the sampler's lock"
wait $holder 2>/dev/null || true
# A sampler that runs but writes no samples (stuck on a program that never ends; here the port map, given all the time in
# the world): doctor says so and its fix ends it; the page's next request ends it too and starts a new one, which samples
frozen_sampler() {
	touch "$t/rc-hang"; rm -f "$W/live.htm" "$R/tmp/arteria/port_status.slow"
	AR_PS_WAIT=600 runi service_event start arteria; waitfor 6 running_sampler; sleep 1
}
frozen_sampler
AR_FROZEN=1 AR_DR_WAIT=3 runi doctor > "$t/doc.out" 2>&1 || true
if running_sampler && hung && grep -q "\[FIX \] running, but no sample written for [0-9]* s: it's stuck waiting on a program that doesn't end (.*sleep" "$t/doc.out" && grep -q "not tested: the sampler is stuck" "$t/doc.out"; then
	AR_FROZEN=1 AR_DR_WAIT=3 runi doctor fix > "$t/doc.out" 2>&1 || true
	if ! running_sampler && ! hung && grep -q "\[DONE\] running, but no sample written" "$t/doc.out"; then ok "doctor: a sampler stuck on a program that never ends is found, and its fix ends it, the program too"
	else bad "doctor fix, a stuck sampler (running: $(running_sampler && echo yes || echo no), hung: $(hung && echo yes || echo no)):"; cat "$t/doc.out"; fi
else bad "doctor, a stuck sampler:"; cat "$t/doc.out"; fi
frozen_sampler; rm -f "$t/rc-hang"; : > "$t/syslog"; old=$(cat "$R/tmp/arteria/sampler.pid" 2>/dev/null)
AR_FROZEN=1 AR_PS_WAIT=1 runi service_event start arteria
waitfor 12 seq_at_least 2
if seq_at_least 2 && ! hung && ! kill -0 "$old" 2>/dev/null && grep -q "the sampler has written no sample for [0-9]* s, waiting on: .*sleep.*Ending it and what it started" "$t/syslog"; then
	ok "a sampler stuck on a program that never ends: the page's next request ends it and what it started, and a new one samples"
else bad "a stuck sampler, the page's request (hung: $(hung && echo yes || echo no)):"; cat "$t/syslog"; fi
runi service_event start arteriastop; waitfor 6 sampler_gone; waitfor 6 no_session
pkill -f "sleep 601" 2>/dev/null || true; rm -f "$R/tmp/arteria/port_status.slow"
# A sampler that does sample is never taken for a stuck one
: > "$t/syslog"; runi service_event start arteria; waitfor 8 seq_at_least 2; sleep 2
AR_FROZEN=5 runi service_event start arteria; sleep 1
if running_sampler && ! grep -q "has written no sample" "$t/syslog"; then ok "a sampler that samples is never taken for a stuck one"
else bad "a sampler that samples was taken for a stuck one:"; cat "$t/syslog"; fi
runi service_event start arteriastop; waitfor 6 sampler_gone; waitfor 6 no_session
rm -rf "$R/tmp/arteria" "$W" "$R/tmp/menuTree.js" "$R/jffs/addons/arteria/webui_page" "$R"/www/user/user*

# /tmp/arteria planted as a link by someone else: Arteria won't use it, so nothing runs or is written through it
mkdir -p "$t/planted"; ln -s "$t/planted" "$R/tmp/arteria"
runi service_event start arteria > "$t/planted.out" 2>&1 || true
sleep 1   # nothing should happen: give a sampler the time it would need to start
if [ -z "$(ls -A "$t/planted")" ] && ! pgrep -f "$script sampler" > /dev/null; then ok "a planted /tmp/arteria link is refused: no sampler, nothing written through it"
else bad "planted /tmp/arteria:"; ls -la "$t/planted"; cat "$t/planted.out"; fi
rm -f "$R/tmp/arteria"

# ---- 3b: the guard: Arteria leaves a busy or overloaded router alone -------------------------------
# Busy (load at least 2 per core, or under 48 MB available): it samples a third as often and starts no node sessions.
# Overloaded (4 per core, or under 24 MB) when the page opens, or three rounds in a row: it pauses for 2 minutes,
# says why on the page and in the system log, and the page's requests don't start it again meanwhile.
lav() { echo "$1 1.00 1.00 3/216 4894" > "$t/proc/loadavg"; }
printf 'processor\t: 0\nprocessor\t: 1\n' > "$t/proc/cpuinfo"
paused_by() { grep -q "\"paused\":\"$1\"" "$W/live.htm" 2>/dev/null; }
paused_load() { paused_by load; }; paused_mem() { paused_by memory; }
lav 9.50; : > "$t/syslog"
runi service_event start arteria
waitfor 8 paused_load
if paused_load && [ -f "$R/tmp/arteria/paused" ] && grep -q 'paused for 2 minutes: the router is busy (load 9.50 on 2 cores)' "$t/syslog"; then
	ok "guard: an overloaded router (load 4 per core) isn't sampled: the page and the log say why"
else bad "guard, overloaded at the start:"; head -c 300 "$W/live.htm"; cat "$t/syslog"; fi
waitfor 4 sampler_gone; runi service_event start arteria; sleep 1
sampler_gone && ok "guard: for 2 minutes after a pause the page's requests don't start it again" || bad "guard: the sampler started again during the pause"
lav 0.50; run status > "$t/status.out" 2>&1 || true
grep -q '^Last pause: .*the router is busy (load 9.50 on 2 cores) (resumes within 2 minutes)' "$t/status.out" && grep -q '^Router:  *load 0.50 on 2 cores' "$t/status.out" \
	&& ok "status: the router's load now, its memory, and the last pause with the load it saw then" || { bad "status, after a pause:"; cat "$t/status.out"; }
lav 0.50; printf 'MemTotal: 500000 kB\nMemFree: 9000 kB\nMemAvailable: 20000 kB\n' > "$t/proc/meminfo"; rm -f "$R/tmp/arteria/paused"
runi service_event start arteria
waitfor 8 paused_mem
paused_mem && grep -q 'low on memory (19 MB available)' "$t/syslog" && ok "guard: a router low on memory (under 24 MB available) isn't sampled" || { bad "guard, memory:"; head -c 300 "$W/live.htm"; cat "$t/syslog"; }
waitfor 4 sampler_gone
# busy: sampled a third as often, never paused; then overloaded for three rounds while sampling: it pauses.
# The page was open before with the node read: while busy, the node isn't shown from that old output, and gets no session.
printf 'MemTotal: 500000 kB\nMemAvailable: 300000 kB\n' > "$t/proc/meminfo"; lav 0.50; rm -f "$R/tmp/arteria/paused"
runi service_event start arteria; waitfor 12 node_read
runi service_event start arteriastop; waitfor 6 sampler_gone; waitfor 6 no_session
s0=$(sessions); rm -f "$W/live.htm"; lav 4.50; : > "$t/syslog"
runi service_event start arteria
waitfor 10 seq_at_least 1
python3 - "$W/live.htm" <<'EOF' && [ "$(sessions)" = "$s0" ] && ok "guard: a busy router (load 2 per core) is sampled a third as often, opens no node session, and the sample says so" || { bad "guard, busy: $(sessions) sessions, $s0 before"; fail=1; }
import json, sys
s = json.load(open(sys.argv[1]))
assert s['interval'] == 3 and s['router']['busy'] == 1 and s['router']['cpus'] == 2 and s['router']['mem'] == 292, (s['interval'], s['router'])
n = s['nodes'][0]
assert n['state'] == 'busy' and n['c'] == [], n   # not 'down' with the clients of the last time
EOF
lav 9.50
waitfor 20 paused_load
paused_load && ! grep -q '"seq"' "$W/live.htm" && ok "guard: overloaded three rounds in a row while sampling, it pauses" || { bad "guard, overloaded while sampling:"; head -c 300 "$W/live.htm"; }
waitfor 4 sampler_gone
grep -q 'paused for 2 minutes' "$t/syslog" && ! grep -q 'sampling stopped: no page' "$t/syslog" && ok "a pause isn't logged as the page closing" || { bad "log after a pause:"; cat "$t/syslog"; }
runi service_event start arteriastop
lav 1.39; rm -f "$t/proc/cpuinfo" "$t/proc/meminfo"; rm -rf "$R/tmp/arteria" "$W"

fi   # the sampling half

if [ "$PART" != sampling ]; then
if [ "$PART" = install ]; then   # what the sampling half leaves for this one: the addon in place, its settings and node key
	mkdir -p "$R/jffs/addons/arteria/.ssh"; chmod 700 "$R/jffs/addons/arteria/.ssh"
	cp "$script" "$inst"; cp "$asp" "$R/jffs/addons/arteria/arteria.asp"
	printf 'INTERVAL=1\nIDLE_STOP=10\n' > "$R/jffs/addons/arteria/config"; printf 'key\n' > "$R/jffs/addons/arteria/node_key"
	# and the router's own key list as nodekey left it, with the user's own key beside Arteria's (uninstall takes out only Arteria's)
	printf 'ssh-ed25519 AAAAown me@laptop\nssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAITEST arteria' > "$t/router-authkeys"
fi
# ---- 4: install and uninstall ----------------------------------------------------------------
printf '#!/bin/sh\n/some/other/script startup &\n' > "$R/jffs/scripts/services-start"
cp "$R/jffs/scripts/services-start" "$t/ss.before"
# 1.0.0's hook line, which started the script for every service event on the router: install replaces it
printf '#!/bin/sh\n/some/other/script event "$@" &\n%s/jffs/addons/arteria/arteria.sh service_event "$@" & # arteria\n' "$R" > "$R/jffs/scripts/service-event"
cp "$R/www/require/modules/menuTree.js" "$t/menu.before"
# what an older version's key setup, or a development version's device recognition, may have left
d="$R/jffs/addons/arteria"; mkdir -p "$d"; echo key > "$d/node_key"
for f in node_key.new.pub discovered fingerbank fingerbank_key; do echo x > "$d/$f"; done
AR_ROOT="$R" AR_PROC="$t/proc" AR_SYS="$t/sys" PATH="$B" "$bb" ash "$script" install < /dev/null > "$t/install.out" 2>&1 || { bad "install failed:"; cat "$t/install.out"; }
[ -s "$d/node_key" ] && ! ls "$d" | grep -q '\.new\|discovered\|fingerbank' \
	&& ok "install tidies files older or development versions left, and keeps the node key" || { bad "after install:"; ls "$d"; }
page=$(cat "$R/jffs/addons/arteria/webui_page" 2>/dev/null || echo none)
[ "$page" = user1.asp ] && [ -f "$R/www/user/user1.asp" ] && ok "install mounts the page in the first free slot" || bad "page slot: $page"
grep -q 'arteria-version: ' "$R/www/user/user1.asp" && ok "mounted page is Arteria's" || bad "mounted page isn't arteria.asp"
m="$R/tmp/menuTree.js"
# exactly one new line, right after Statistic in Traffic Analyzer; the code lines untouched
if [ "$(grep -c 'tabName: "Arteria"' "$m")" = 1 ] && [ "$(wc -l < "$m")" -eq $(( $(wc -l < "$t/menu.before") + 1 )) ] \
	&& grep -A1 'url: "TrafficAnalyzer_Statistic.asp"' "$m" | tail -n 1 | grep -q 'tabName: "Arteria"' \
	&& [ "$(grep -c 'tab\[index\] = {url: "Main_TrafficMonitor_realtime.asp"' "$m")" = 2 ]; then
	ok "menu: Arteria right after Statistic in Traffic Analyzer, nothing else touched"
else bad "menu:"; cat "$m"; fi
grep -q 'Traffic Analyzer -> Arteria' "$t/install.out" && ok "install points to Traffic Analyzer" || { bad "install output:"; cat "$t/install.out"; }
# A router without Traffic Analyzer (no Trend Micro engine, or not in router mode): last in Network Tools
{ echo 'nvram() { case "$2" in rc_support) echo "mssid 2.4G 5G wl6 amas" ;; esac; }'; sed -n '/^after_tab() {/,/^}/p;/^tab_count() {/p;/^menu_insert() {/,/^}/p' "$script"; } > "$t/menu_fns.sh"
cp "$t/menu.before" "$t/nt.js"
r=$(PATH="$B" "$bb" sh -c ". '$t/menu_fns.sh'; menu_insert '$t/nt.js' '{url: \"user4.asp\", tabName: \"Arteria\"},'; echo \"\$where|\$added\"")
if [ "$r" = "Network Tools|1" ] && [ "$(wc -l < "$t/nt.js")" -eq $(( $(wc -l < "$t/menu.before") + 1 )) ] \
	&& grep -A1 'tabName: "Arteria"' "$t/nt.js" | tail -n 1 | grep -q 'url: "NULL"' \
	&& [ "$(grep -B1 'tabName: "Arteria"' "$t/nt.js" | head -n 1 | grep -c 'Advanced_Wireless_Survey.asp')" = 1 ]; then
	ok "menu without Traffic Analyzer: last in Network Tools"
else bad "Network Tools menu ($r):"; grep -n -B2 -A2 Arteria "$t/nt.js"; fi
grep -q "arteria.sh startup & # arteria" "$R/jffs/scripts/services-start" && grep -q 'service_event "$@" & ;; esac # arteria' "$R/jffs/scripts/service-event" && ok "hooks added" || bad "hooks missing"
se="$R/jffs/scripts/service-event"
if [ "$(grep -c '# arteria$' "$se")" = 1 ] && sed -n 2p "$se" | grep -q '^case "\$2" in arteria\*) .*arteria\.sh service_event "\$@" & ;; esac # arteria$' \
	&& grep -q '^/some/other/script event' "$se" && sed -n 2p "$R/jffs/scripts/services-start" | grep -q 'arteria.sh startup & # arteria$'; then
	ok "the hook lines go first (nothing before them can stop them), replacing 1.0.0's line; other scripts' lines stay"
else bad "service-event hook:"; cat "$se"; fi
hook() { AR_ROOT="$R" AR_PROC="$t/proc" AR_SYS="$t/sys" PATH="$B" "$bb" sh "$se" "$@" 2>/dev/null; }   # the other script's line isn't there to run
rm -f "$R/tmp/arteria/heartbeat"; hook restart wan; sleep 1
[ ! -f "$R/tmp/arteria/heartbeat" ] && ok "the hook starts Arteria for its own events only, not for the router's others" || bad "the hook ran Arteria for 'restart wan'"
hook start arteria; hb_made() { [ -f "$R/tmp/arteria/heartbeat" ]; }; waitfor 5 hb_made
hb_made && ok "the hook passes the page's request on" || bad "the hook didn't pass 'start arteria' on"
hook start arteriastop; waitfor 6 sampler_gone; waitfor 6 no_session
grep -qi "key login works\|Node(s) without the key" "$t/install.out" && ok "install checks node access" || { bad "install didn't check the nodes:"; cat "$t/install.out"; }
# /tmp/menuTree.js hard-linked to a root-only file elsewhere in /tmp (/tmp/etc's, say): it isn't edited or mounted as the menu,
# and the file it's linked to keeps its content and mode; the menu is made again from the firmware's
printf 'root:SECRET:0:0\n' > "$R/tmp/hl-secret"; chmod 600 "$R/tmp/hl-secret"; ln -f "$R/tmp/hl-secret" "$R/tmp/menuTree.js"
runi startup > "$t/hl.out" 2>&1 || true
if [ "$(cat "$R/tmp/hl-secret")" = "root:SECRET:0:0" ] && [ "$(stat -c %a "$R/tmp/hl-secret")" = 600 ] && [ "$(stat -c %h "$R/tmp/hl-secret")" = 1 ] \
	&& grep -q 'tabName: "Arteria"' "$R/tmp/menuTree.js" && ! grep -q SECRET "$R/tmp/menuTree.js"; then
	ok "a /tmp/menuTree.js hard-linked to another file is replaced with the firmware's menu, never edited, the other file untouched"
else bad "a hard-linked menu copy:"; cat "$t/hl.out"; ls -l "$R/tmp/hl-secret" "$R/tmp/menuTree.js"; fi
rm -f "$R/tmp/hl-secret"
# A menu copy that can't be replaced at all (not even with its mounts off): it is left exactly as it was, never cut short,
# and Arteria says so
cp "$R/tmp/menuTree.js" "$t/menu.keep"; rm -f "$B/mv"
printf '#!%s sh\nfor a; do l=$a; done\ncase "$l" in */tmp/menuTree.js) echo "mv: can'"'"'t rename '"'"'$1'"'"': Read-only file system" >&2; exit 1 ;; esac\nexec "%s" mv "$@"\n' "$bb" "$bb" > "$B/mv"; chmod +x "$B/mv"
sed -i '/tabName: "Arteria"/d' "$R/tmp/menuTree.js"; cp "$R/tmp/menuTree.js" "$t/menu.before-ro"
runi startup > "$t/ro.out" 2>&1 || true
rm -f "$B/mv"; ln -s "$bb" "$B/mv"
if cmp -s "$R/tmp/menuTree.js" "$t/menu.before-ro" && grep -q "Couldn't update the menu" "$t/ro.out" && [ "$(menu_mounts)" = 1 ]; then
	ok "a menu copy that can't be replaced is left exactly as it was, mounted once, and Arteria says so"
else bad "a menu copy that can't be replaced:"; cat "$t/ro.out"; diff "$t/menu.before-ro" "$R/tmp/menuTree.js" | head -5; fi
cp "$t/menu.keep" "$R/tmp/menuTree.js"
# The menu mounted twice, one over the other: as on the router, /tmp/menuTree.js can't be renamed over then ("Device or
# resource busy"). The mounts come off, the menu is renamed into place, nothing is left behind in /tmp/arteria, nothing
# alarming is printed, and it's mounted once again afterwards, so the next change is renamed into place as usual
[ "$(menu_mounts)" = 1 ] || bad "install should leave the menu mounted once, not $(menu_mounts) times"
stack_menu
rm -f "$B/mv"
printf '#!%s sh\nfor a; do l=$a; done\ncase "$l" in */tmp/menuTree.js) [ "$(grep -c " %s " "%s")" -gt 1 ] && { echo "mv: can'"'"'t rename '"'"'$1'"'"': Device or resource busy" >&2; exit 1; } ;; esac\nexec "%s" mv "$@"\n' "$bb" "$R/www/require/modules/menuTree.js" "$t/proc/mounts" "$bb" > "$B/mv"; chmod +x "$B/mv"
sed -i '/tabName: "Arteria"/d' "$R/tmp/menuTree.js"
runi startup > "$t/busy.out" 2>&1 || true
sed -i '/tabName: "Arteria"/d' "$R/tmp/menuTree.js"
runi startup > "$t/busy2.out" 2>&1 || true
rm -f "$B/mv"; ln -s "$bb" "$B/mv"
if [ "$(grep -c 'tabName: "Arteria"' "$R/tmp/menuTree.js")" = 1 ] && ! ls "$R/tmp/arteria" | grep -q '^menuTree\.[0-9]' && ! grep -q "can't rename\|Couldn't" "$t/busy.out" "$t/busy2.out" && [ "$(menu_mounts)" = 1 ]; then
	ok "the menu mounted twice over itself: written in place, nothing left behind, and mounted once again"
else bad "menu mounted twice over itself:"; cat "$t/busy.out" "$t/busy2.out"; ls "$R/tmp/arteria"; grep -c Arteria "$R/tmp/menuTree.js"; menu_mounts; fi

# ---- 5: update and update dev install only a whole download of the right version --------------
# A stand-in curl serves GitHub's addresses from $t/srv: the latest release's tag, branches, raw files.
srv=$t/srv; mkdir -p "$srv/api/branches" "$srv/raw"
cat > "$B/curl" <<EOF
#!$bb sh
o=""; w=""; url=""
while [ \$# -gt 0 ]; do
	case "\$1" in -o) o=\$2; shift ;; -w) w=\$2; shift ;; -H|--retry|--connect-timeout) shift ;; -*) ;; *) url=\$1 ;; esac
	shift
done
echo "\$url" >> "$t/curl.log"
[ -f "$t/offline" ] && { [ -n "\$w" ] && printf 000; exit 7; }   # no connection
case "\$url" in
	https://raw.githubusercontent.com/IfSugar/arteria/*) f="$srv/raw/\${url#https://raw.githubusercontent.com/IfSugar/arteria/}" ;;
	https://api.github.com/repos/IfSugar/arteria/releases/latest) f="$srv/api/latest" ;;
	https://api.github.com/repos/IfSugar/arteria/branches/*) f="$srv/api/branches/\${url#https://api.github.com/repos/IfSugar/arteria/branches/}" ;;
	*) f=/nonexistent ;;
esac
if [ -f "\$f" ]; then if [ -n "\$o" ]; then cat "\$f" > "\$o"; else cat "\$f"; fi; [ -n "\$w" ] && printf 200; exit 0; fi
[ -n "\$w" ] && printf 404
exit 22
EOF
chmod +x "$B/curl"
cur=$(sed -n 's/^VERSION="\([0-9.]*\)".*/\1/p' "$script")
release() {   # dir version: a whole release of this script and page, renumbered
	mkdir -p "$srv/raw/$1"
	sed "s/^VERSION=\"$cur\"/VERSION=\"$2\"/" "$script" > "$srv/raw/$1/arteria.sh"
	sed "s/arteria-version: $cur /arteria-version: $2 /" "$asp" > "$srv/raw/$1/arteria.asp"
}
upd() { AR_ROOT="$R" AR_PROC="$t/proc" AR_SYS="$t/sys" PATH="$B" "$bb" ash "$R/jffs/addons/arteria/arteria.sh" "$@" < /dev/null > "$t/upd.out" 2>&1; }
inst_ver() { sed -n 's/^VERSION="\([0-9.]*\)".*/\1/p' "$R/jffs/addons/arteria/arteria.sh"; }
upd update || true   # nothing published yet: GitHub answers 404
grep -q 'No release of Arteria has been published yet' "$t/upd.out" && grep -q 'update dev' "$t/upd.out" && [ "$(inst_ver)" = "$cur" ] \
	&& ok "update: with no release yet, it says so and points to 'update dev'" || { bad "update, no release:"; cat "$t/upd.out"; }
touch "$t/offline"; upd update || true; rm -f "$t/offline"
grep -q "Couldn't reach GitHub" "$t/upd.out" && ok "update: without a connection, it says so" || { bad "update, offline:"; cat "$t/upd.out"; }
printf '{"tag_name": "%s"}' "$cur" > "$srv/api/latest"; release "$cur" "$cur"
upd update || true; grep -q 'Already up to date' "$t/upd.out" && [ "$(inst_ver)" = "$cur" ] && ok "update: the same version changes nothing" || { bad "update, same version:"; cat "$t/upd.out"; }
printf '{"tag_name": "9.9.9"}' > "$srv/api/latest"; release 9.9.9 9.9.9
sed -i '/^# Keep this dispatch last/,$d' "$srv/raw/9.9.9/arteria.sh"   # cut off before the dispatch: still passes sh -n
upd update || true
grep -q 'looks incomplete' "$t/upd.out" && [ "$(inst_ver)" = "$cur" ] && ok "update: a script cut short is refused" || { bad "update, cut script:"; cat "$t/upd.out"; }
release 9.9.9 9.9.9; head -n 40 "$asp" | sed "s/arteria-version: $cur /arteria-version: 9.9.9 /" > "$srv/raw/9.9.9/arteria.asp"
upd update || true
grep -q 'matching web page' "$t/upd.out" && [ "$(inst_ver)" = "$cur" ] && ok "update: a page cut short is refused" || { bad "update, cut page:"; cat "$t/upd.out"; }
release 9.9.9 9.9.9; sed -i 's/arteria-version: 9.9.9 /arteria-version: 9.9.8 /' "$srv/raw/9.9.9/arteria.asp"
upd update || true
grep -q 'matching web page' "$t/upd.out" && [ "$(inst_ver)" = "$cur" ] && ok "update: a page of another version is refused" || { bad "update, page version:"; cat "$t/upd.out"; }
release 9.9.9 9.9.9; sed -i 's/^INTERVAL=.*/INTERVAL=3/' "$R/jffs/addons/arteria/config"
upd update || true
if [ "$(inst_ver)" = 9.9.9 ] && grep -q 'arteria-version: 9.9.9 ' "$R/jffs/addons/arteria/arteria.asp" && grep -q '^INTERVAL=3' "$R/jffs/addons/arteria/config" \
	&& [ "$(grep -c '# arteria$' "$R/jffs/scripts/services-start")" = 1 ] && [ "$(grep -c '# arteria$' "$R/jffs/scripts/service-event")" = 1 ] && [ ! -f "$R/jffs/addons/arteria/build" ]; then
	ok "update: a newer release is installed, settings kept, one hook line each"
else bad "update to 9.9.9:"; cat "$t/upd.out"; fi
printf '{"tag_name": "%s"}' "$cur" > "$srv/api/latest"
upd update || true; grep -q 'newer than the latest release' "$t/upd.out" && [ "$(inst_ver)" = 9.9.9 ] && ok "update: never goes back to an older release unless forced" || { bad "update, older:"; cat "$t/upd.out"; }
: > "$t/curl.log"; badnames=""
for br in 'a..b' '-x' 'refs/heads/main' 'a b' 'pull/1/head' '/x' 'x/'; do
	upd update dev "$br" || true
	grep -q "isn't a branch name" "$t/upd.out" || badnames="$badnames [$br]"
done
[ -z "$badnames" ] && [ ! -s "$t/curl.log" ] && ok "update dev: refuses what isn't a branch name, before any download" || { bad "update dev names:$badnames"; cat "$t/curl.log"; }
sha=0123456789abcdef0123456789abcdef01234567
mkdir -p "$srv/api/branches/fix"; printf '{"name": "fix/menu", "commit": {"sha": "%s"}}' "$sha" > "$srv/api/branches/fix/menu"; release "$sha" 9.9.10
upd update dev fix/menu || true
if [ "$(inst_ver)" = 9.9.10 ] && grep -q "^dev fix/menu 0123456 " "$R/jffs/addons/arteria/build" 2>/dev/null \
	&& ! grep -v "/$sha/\|branches/fix/menu" "$t/curl.log" | grep -q .; then
	ok "update dev <branch>: that branch's newest commit, fetched by its commit id, marked as a development version"
else bad "update dev fix/menu:"; cat "$t/upd.out" "$t/curl.log"; fi
# A development version tells amtm not to compare it with the release by MD5 (amtm took a development version for an MD5 update
# of the release with the same number, and put the release back over it). Through amtm it's replaced only by a newer release.
printf '{"tag_name": "9.9.10"}' > "$srv/api/latest"; release 9.9.10 9.9.10
n_md5=$(grep -c '^# amtm NoMD5check' "$R/jffs/addons/arteria/arteria.sh")
upd amtmupdate && rc=0 || rc=1
if [ "$n_md5" = 1 ] && [ "$(sed -n 2p "$R/jffs/addons/arteria/arteria.sh" | cut -c1-17)" = '# amtm NoMD5check' ] && [ $rc = 0 ] \
	&& grep -q "Kept the development version: fix/menu @ 0123456, installed .*: the latest release, 9.9.10, isn't newer" "$R/tmp/arteria/amtmupdate.log" \
	&& grep -q "^dev fix/menu 0123456 " "$R/jffs/addons/arteria/build" && sh -n "$R/jffs/addons/arteria/arteria.sh"; then
	ok "update dev: amtm is told not to compare it by MD5; amtmupdate keeps it unless a newer release is out"
else bad "amtm and a development version (marks: $n_md5, rc $rc):"; cat "$t/upd.out" "$R/tmp/arteria/amtmupdate.log"; fi
# a newer release, though, does replace it through amtm, as the release's own file (put the development version back after)
printf '{"tag_name": "9.9.11"}' > "$srv/api/latest"; release 9.9.11 9.9.11
cp "$R/jffs/addons/arteria/arteria.sh" "$t/dev.sh"; cp "$R/jffs/addons/arteria/arteria.asp" "$t/dev.asp"; cp "$R/jffs/addons/arteria/build" "$t/dev.build"
upd amtmupdate && rc=0 || rc=1
if [ $rc = 0 ] && [ "$(inst_ver)" = 9.9.11 ] && [ ! -f "$R/jffs/addons/arteria/build" ] && cmp -s "$R/jffs/addons/arteria/arteria.sh" "$srv/raw/9.9.11/arteria.sh"; then
	ok "amtmupdate: a newer release replaces a development version, as the release's own file"
else bad "amtmupdate, newer release over a development version (rc $rc):"; cat "$t/upd.out" "$R/tmp/arteria/amtmupdate.log"; fi
cp "$t/dev.sh" "$R/jffs/addons/arteria/arteria.sh"; cp "$t/dev.asp" "$R/jffs/addons/arteria/arteria.asp"; cp "$t/dev.build" "$R/jffs/addons/arteria/build"
printf '{"tag_name": "9.9.10"}' > "$srv/api/latest"
# back to a release from a development version: the same number is installed again, and install takes the marks away
upd update || true
if grep -q "Updating 9.9.10 (development version: fix/menu @ 0123456, installed .*) -> 9.9.10, the release" "$t/upd.out" && [ "$(inst_ver)" = 9.9.10 ] && [ ! -f "$R/jffs/addons/arteria/build" ] \
	&& ! grep -q '^# amtm NoMD5check' "$R/jffs/addons/arteria/arteria.sh" && cmp -s "$R/jffs/addons/arteria/arteria.sh" "$srv/raw/9.9.10/arteria.sh"; then
	ok "update: from a development version back to the release, the marks are gone (the script is the release's own file)"
else bad "update after update dev:"; cat "$t/upd.out"; fi
# doctor: the known problems, found, then fixed. What going back to 1.0.0 leaves (its own hook line next to today's), a
# file an old version left, page files anyone could change, a client list copy left after the page closed, a node
# session left running; then a command that crashes on the node. Never a name, MAC or IP in what it says.
# doctor's own waits for the page's request are up to 20 s (a busy router is slow): here a request takes about 1 s, and one
# that can't arrive (a broken hook) would only wait the whole time
doc() { AR_DR_WAIT=${AR_DR_WAIT:-5} AR_ROOT="$R" AR_PROC="$t/proc" AR_SYS="$t/sys" PATH="$B" "$bb" ash "$R/jffs/addons/arteria/arteria.sh" doctor "$@" > "$t/doc.out" 2>&1; }
printf '%s/jffs/addons/arteria/arteria.sh service_event "$@" & # arteria\n' "$R" >> "$R/jffs/scripts/service-event"
echo pub > "$R/jffs/addons/arteria/node_key.new.pub"
mkdir -p "$W"; echo '{}' > "$W/clist.htm"; chmod 777 "$W"; chmod 666 "$W/clist.htm"
printf 'while :; do sleep 1; done\n' > "$t/loop.sh"
(env PATH="$B" HOME="$R/jffs/addons/arteria" "$B/dbclient" -o BatchMode=yes -K 10 -I 30 -p 2222 -i "$R/jffs/addons/arteria/node_key" admin@192.168.50.10 "# arteria node script
$(cat "$t/loop.sh")" < /dev/null > /dev/null 2>&1 &)
left_session() { pgrep -f "$B/dbclient .* -K 10 -I 30 .*# arteria node script" > /dev/null 2>&1; }
waitfor 3 left_session
doc && rc=0 || rc=1
if [ $rc = 1 ] && grep -q '^  \[FIX \] service-event has 2 lines of Arteria' "$t/doc.out" && grep -q '^  \[ OK \] services-start: ' "$t/doc.out" \
	&& grep -q '^  \[FIX \] 1 file(s) an older' "$t/doc.out" && grep -q '^  \[FIX \] .* can be changed by any program' "$t/doc.out" \
	&& grep -q '^  \[FIX \] a copy of the router' "$t/doc.out" && grep -q '^  \[FIX \] 1 node session(s) still running' "$t/doc.out" \
	&& grep -q '^  \[ OK \] node 1 (RP-AX56): key login works' "$t/doc.out" && ! grep -q '192\.168\|02:CC\|Hall' "$t/doc.out"; then
	ok "doctor: finds what going back to 1.0.0 leaves, old files, open permissions, a leftover client list and node session"
else bad "doctor:"; cat "$t/doc.out"; fi
# (the first run's request test started a sampler, which already tightened the permissions and removed the copy of the list)
doc fix || true; grep -q '^Fixed 3 problem(s)\.$' "$t/doc.out" && fixed=1 || { fixed=0; cat "$t/doc.out"; }
doc && rc=0 || rc=1
if [ $rc = 0 ] && [ $fixed = 1 ] && grep -q 'Nothing wrong found' "$t/doc.out" && [ "$(grep -c '# arteria$' "$R/jffs/scripts/service-event")" = 1 ] \
	&& grep -qxF "case \"\$2\" in arteria*) $R/jffs/addons/arteria/arteria.sh service_event \"\$@\" & ;; esac # arteria" "$R/jffs/scripts/service-event" \
	&& grep -q '/some/other/script event' "$R/jffs/scripts/service-event" && [ "$(stat -c %a "$W")" = 755 ] && [ ! -e "$W/clist.htm" ] \
	&& [ ! -e "$R/jffs/addons/arteria/node_key.new.pub" ] && ! left_session \
	&& grep -q "^  \[ OK \] a request like the page's reached Arteria in [0-9]* s, and its first samples came [0-9]* s later$" "$t/doc.out"; then
	ok "doctor fix: one hook line, today's (others' lines kept), files tidied, permissions tightened, the session stopped; the page's requests work"
else bad "doctor fix:"; cat "$t/doc.out"; grep -n . "$R/jffs/scripts/service-event"; ls -la "$W"; fi
# The menu mounted twice, one over the other: doctor says so, and doctor fix mounts it once
stack_menu; doc || true
if grep -q "^  \[FIX \] the router's menu is mounted 2 times, one over another" "$t/doc.out"; then
	doc fix || true
	if [ "$(menu_mounts)" = 1 ] && grep -q "^  \[DONE\] the router's menu is mounted 2 times.*: fixed$" "$t/doc.out"; then
		ok "doctor: the menu mounted twice over itself is found, and doctor fix mounts it once"
	else bad "doctor fix, menu mounted twice:"; cat "$t/doc.out"; menu_mounts; fi
else bad "doctor didn't find the menu mounted twice:"; cat "$t/doc.out"; fi
# A line before Arteria's that ends service-event: the page's requests never reach it. doctor says so (after a short wait here)
# and moves Arteria's line first; then the requests work.
printf '#!/bin/sh\nexit 0\ncase "$2" in arteria*) %s/jffs/addons/arteria/arteria.sh service_event "$@" & ;; esac # arteria\n' "$R" > "$se"
AR_DR_WAIT=2 doc || true
if grep -q "^  \[FIX \] service-event: Arteria's line isn't first" "$t/doc.out" && grep -q "^  \[WARN\] a request like the page's (start_arteria) didn't reach Arteria within 2 s" "$t/doc.out"; then
	AR_DR_WAIT=5 doc fix || true
	if sed -n 2p "$se" | grep -q '# arteria$' && grep -q "^  \[ OK \] a request like the page's reached Arteria" "$t/doc.out"; then
		ok "doctor: a line before Arteria's that ends service-event keeps the page's requests out; doctor fix puts Arteria's line first"
	else bad "doctor fix, a line before Arteria's:"; cat "$t/doc.out"; cat "$se"; fi
else bad "doctor, a line before Arteria's:"; cat "$t/doc.out"; fi
# Windows line endings: the router can't run the file at all
sed -i 's/$/\r/' "$se"; doc || true
grep -q "^  \[FIX \] service-event has Windows line endings" "$t/doc.out" && ! grep -q "service-event has no line of Arteria's\|aren't Arteria's own" "$t/doc.out" \
	&& { doc fix || true; ! grep -q "$(printf '\r')" "$se"; } \
	&& ok "doctor: a hook file with Windows line endings is found, and fixed" || { bad "doctor, CRLF:"; cat "$t/doc.out"; }
# Something left holding the sampler's lock: every sampler the page starts gives up at once, and says why
( exec "$bb" sh -c 'flock 9; while :; do sleep 1; done' arteria-lock-holder 9>"$R/tmp/arteria/sampler.lock" ) & holder=$!
sleep 0.5; AR_DR_WAIT=3 doc || true
if grep -q "^  \[FIX \] something still holds the sampler's lock" "$t/doc.out" && grep -q "no samples came within 3 s" "$t/doc.out" && grep -q 'another sampler holds' "$t/doc.out"; then
	AR_DR_WAIT=5 doc fix || true
	kill -0 $holder 2>/dev/null && { bad "doctor fix left the lock holder running"; kill $holder; } || ok "doctor: a process left holding the sampler's lock is found, with the sampler's own error, and doctor fix ends it"
	grep -q "while :" "$t/doc.out" && bad "doctor showed the lock holder's whole command line (only its program should show)"
else bad "doctor, lock held:"; cat "$t/doc.out"; kill $holder 2>/dev/null; fi
wait $holder 2>/dev/null || true
# A hook file whose rewrite comes out cut short (a full JFFS): it's put back as it was, with the other programs' lines, and
# the system log says so
printf '#!/bin/sh\n/some/other/script event "$@" &\n/some/third/script "$@" &\n' > "$se"; cp "$se" "$t/se.before"
mv "$B/cat" "$t/cat.real" 2>/dev/null || rm -f "$B/cat"
printf '#!%s sh\ncase "$1" in */service-event.[0-9]*) [ -f "%s/cat-short" ] && { head -c 12 "$1"; exit 1; } ;; esac\nexec "%s" cat "$@"\n' "$bb" "$t" "$bb" > "$B/cat"; chmod +x "$B/cat"
touch "$t/cat-short"; doc fix || true; rm -f "$t/cat-short" "$B/cat"; ln -s "$bb" "$B/cat"
if cmp -s "$se" "$t/se.before" && grep -q "couldn't rewrite .*service-event (JFFS full?): left as it was" "$t/syslog" && ! ls "$R/jffs/scripts" | grep -q '\.[oc]*[0-9]'; then
	ok "a hook file whose rewrite comes out cut short is put back as it was, other programs' lines kept"
else bad "a hook rewrite cut short:"; cat "$se"; tail -3 "$t/syslog"; ls "$R/jffs/scripts"; fi
doc fix || true   # and then put right
# What doctor and debug show of things outside Arteria: another program's line in service-event by its program only (the rest
# can hold a password), and no system log that isn't root's own file (a link planted in /tmp)
printf '/opt/bin/ddns-update -u me:S3cretPass https://dyn.example.invalid/update\nTOKEN=x wget -qO- https://dyn.example.invalid/u?token=SECRETTOKEN123\n' >> "$se"
printf 'arteria PLANTED-LOG-LINE\n' > "$t/planted.log"; ln -sf "$t/planted.log" "$R/tmp/syslog.log-1"
AR_DR_WAIT=2 doc || true; run debug > "$t/debug3.out" 2>&1 || true
sed -i '/S3cretPass/d; /SECRETTOKEN/d' "$se"; rm -f "$R/tmp/syslog.log-1"
if grep -q 'line [0-9]*: ddns-update$' "$t/doc.out" && grep -q 'line [0-9]*: wget$' "$t/doc.out" && ! grep -q 'S3cretPass\|SECRETTOKEN\|dyn\.example' "$t/doc.out" "$t/debug3.out" \
	&& ! grep -q PLANTED "$t/doc.out" "$t/debug3.out"; then
	ok "doctor names another program waiting in service-event by its program only, and reads no system log planted in /tmp"
else bad "doctor/debug, outside lines:"; grep -n 'ddns\|S3cret\|PLANTED\|line [0-9]*:' "$t/doc.out" "$t/debug3.out"; fi
# A node whose devices are on interfaces it takes for its uplink: doctor warns, and asks for the line
touch "$t/node-all-listed" "$t/node-not-ap"; doc || true; rm -f "$t/node-all-listed" "$t/node-not-ap"
grep -q "^  \[WARN\] node 1 (RP-AX56): key login works, but Arteria's script reads 0 device(s).*its devices are on an interface it took for the uplink" "$t/doc.out" \
	&& ok "doctor warns when a node's devices are on an interface it takes for the uplink" || { bad "doctor, devices on the uplink:"; cat "$t/doc.out"; }
touch "$t/node-cut-crash"; doc || true; rm -f "$t/node-cut-crash"
if grep -q "^  \[WARN\] node 1 (RP-AX56): something crashed on the node running Arteria's script, at: cut " "$t/doc.out" \
	&& grep -q '^== node 1 (RP-AX56)' "$R/tmp/arteria/node-trace.txt" && ! grep -qi '192\.168\|02:CC' "$t/doc.out" "$R/tmp/arteria/node-trace.txt"; then
	ok "doctor: a command that crashes on a node is named, its trace saved without addresses"
else bad "doctor, a crash on the node:"; cat "$t/doc.out"; fi
own_key=$(grep -c '^ssh-ed25519 AAAAown me@laptop$' "$t/router-authkeys" 2>/dev/null)
AR_ROOT="$R" AR_PROC="$t/proc" AR_SYS="$t/sys" PATH="$B" "$bb" ash "$R/jffs/addons/arteria/arteria.sh" uninstall > "$t/uninstall.out" 2>&1 || bad "uninstall failed"
[ ! -e "$R/jffs/addons/arteria" ] && [ ! -e "$R/www/user/user1.asp" ] && ok "uninstall removes the addon and its page" || bad "files left after uninstall"
if [ -f "$t/router-authkeys" ] && ! grep -q 'arteria' "$t/router-authkeys" && { [ "$own_key" = 0 ] || grep -q '^ssh-ed25519 AAAAown me@laptop$' "$t/router-authkeys"; }; then
	ok "uninstall takes the key out of the router's own list$( [ "$own_key" = 1 ] && printf ', and leaves your own')"
else bad "uninstall left the key in the router's list (or there was no list to check):"; cat "$t/router-authkeys" 2>/dev/null; fi
cmp -s "$R/jffs/scripts/services-start" "$t/ss.before" && ok "other scripts' hook lines untouched" || { bad "services-start changed:"; cat "$R/jffs/scripts/services-start"; }
grep -q Arteria "$m" && bad "menu line left behind" || ok "menu line removed"

# A page someone planted next to the installer (a link, or a file that isn't root's own) is never installed:
# the real one is downloaded from the release instead.
mkdir -p "$t/inst"; cp "$script" "$t/inst/arteria.sh"
printf 'PLANTED <!-- arteria-version: %s -->\n</html>\n' "$cur" > "$t/planted.asp"; ln -s "$t/planted.asp" "$t/inst/arteria.asp"
printf '{"tag_name": "%s"}' "$cur" > "$srv/api/latest"; release "$cur" "$cur"; : > "$t/curl.log"
AR_ROOT="$R" AR_PROC="$t/proc" AR_SYS="$t/sys" PATH="$B" "$bb" ash "$t/inst/arteria.sh" install < /dev/null > "$t/inst.out" 2>&1 || true
if ! grep -q PLANTED "$R/jffs/addons/arteria/arteria.asp" 2>/dev/null && grep -q "arteria-version: $cur " "$R/jffs/addons/arteria/arteria.asp" && grep -q "/$cur/arteria.asp" "$t/curl.log"; then
	ok "install: a page planted next to the installer is ignored, the release's is downloaded"
else bad "planted page:"; cat "$t/inst.out"; head -3 "$R/jffs/addons/arteria/arteria.asp"; fi
AR_ROOT="$R" AR_PROC="$t/proc" AR_SYS="$t/sys" PATH="$B" "$bb" ash "$R/jffs/addons/arteria/arteria.sh" uninstall > /dev/null 2>&1 || true
fi   # the install half

[ $fail -eq 0 ] && echo "Router: all checks passed ($PART)." || { echo "::error::Router checks failed ($PART)."; exit 1; }
