#!/usr/bin/env python3
"""Serve arteria.asp with made-up data, the way the router would, to look at the page without a router.

    python3 .github/tests/preview.py [scenario] [port]      then open http://localhost:8000/user1.asp

Scenarios: home (default), overload (the router paused itself), dead (no samples ever), nokey, offline, weak, busy, speedtest, quiet, nonode, bulbs, crowd, nodecrowd, house, kinds1..kinds6, newer, hostile, mesh4 (four nodes: more than the map has zones),
wired (a managed switch with four devices on a LAN port, a device on the node's LAN port, a phone on the node's guest network),
meshswitch, meshswitch1, meshswitch2, meshchain, meshnokey (three nodes on a switch; with one device on it, or two; a node wired behind another; a node not read).
Counters grow with the clock at each device's rate, so the page computes live rates exactly as it
does on a router. All names and addresses are made up.
"""
import json
import urllib.parse, math, os, random, sys, time, re
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

HERE = os.path.dirname(os.path.abspath(__file__))
ASP = os.path.join(HERE, '..', '..', 'arteria.asp')
SCN = sys.argv[1] if len(sys.argv) > 1 else 'home'
PORT = int(sys.argv[2]) if len(sys.argv) > 2 else 8000
T0 = time.time()
NODE = '02:10:00:00:00:80'
OWN = ['00:00:5E:00:53:FC', '00:00:5E:00:53:FD', '02:00:5E:00:53:FC', '02:00:5E:00:53:FD']

# (mac, name, where, band/port, down Mb/s, up Mb/s, rssi)  where: router | node | wired
DEVICES = [
    ('02:CC:00:00:00:01', 'MacBook Pro', 'router', '5', 96.0, 5.8, -51),
    ('02:CC:00:00:00:02', 'Pixel 8', 'router', '5', 12.4, 1.1, -60),
    ('02:CC:00:00:00:03', 'Kitchen speaker', 'router', '2.4', 0.32, 0.05, -61),
    ('02:CC:00:00:00:04', 'Smart plug', 'router', '2.4', 0.002, 0.003, -63),
    ('02:CC:00:00:00:05', 'Work laptop', 'router', '5', 3.2, 0.9, -48),
    ('02:CC:00:00:00:06', 'Doorbell camera', 'router', '2.4', 0.05, 1.8, -66),
    ('02:CC:00:00:00:09', 'Ugreen NAS', 'wired', 'eth5', 1.9, 41.2, None),
    ('02:CC:00:00:00:11', 'LG TV', 'node', '5', 40.6, 0.7, -57),
    ('02:CC:00:00:00:12', 'iPad', 'node', '5', 11.0, 2.1, -62),
    ('02:CC:00:00:00:13', 'Samsung TV', 'node', '5', 6.4, 0.3, -66),
    ('02:CC:00:00:00:14', 'Thermostat', 'node', '2.4', 0.004, 0.006, -55),
    ('02:CC:00:00:00:15', 'Robot vacuum', 'node', '2.4', 0.02, 0.04, -53),
    ('02:CC:00:00:00:16', 'Galaxy S24', 'node', '5', 2.3, 0.4, -61),
]
# Extra facts about a device, by MAC: the icon number saved in the router's client list ("ctype"), what the
# router detected ("ntype", "os", "vendor", "vc" = DHCP vendor class), its DHCP host name ("host"), and
# "nick": False for a device the user never named (so the page has to work its name out).
X = {}
def dev(mac, name, where, band, d, u, rssi, **x):
    DEVICES.append((mac, name, where, band, d, u, rssi)); X[mac] = x
if SCN == 'bulbs':   # the real-world mix: a desktop PC, a Mac desktop, an AC unit, and 18 quiet bulbs on the tray
    DEVICES = [d for d in DEVICES if d[1] not in ('Smart plug', 'Thermostat', 'Robot vacuum')]
    dev('02:CC:00:00:02:01', 'DESKTOP-K3M9QZ1', 'router', '5', 22.0, 3.1, -55, nick=False, host='DESKTOP-K3M9QZ1', ntype=34, os=2, vc='MSFT 5.0')
    dev('02:CC:00:00:02:02', 'Studio Mac', 'wired', 'eth4', 30.0, 9.0, None, ctype=6, ntype=6, os=5, host='Mac-Studio', vendor='Apple, Inc.')
    dev('02:CC:00:00:02:03', 'Bedroom AC', 'router', '2.4', 0.01, 0.01, -64, host='DaikinAP12345')
    dev('06:CC:00:00:02:04', '', 'router', '5', 0.8, 0.2, -58, nick=False, host='Annas-iPhone')            # a private address, named by its host name
    dev('0A:CC:00:00:02:05', '', 'node', '5', 0.6, 0.1, -60, nick=False, host='Toms-iPad')                  # rotated: "Tom's tablet" was named under 02:CC:00:00:0F:05
    X['02:CC:00:00:0F:05'] = dict(nickonly="Tom's tablet", host='Toms-iPad', ctype=21)
    for i in range(18):
        dev('02:CC:00:00:03:%02X' % i, '', 'router' if i % 3 else 'node', '2.4', 0.002 + (i % 6) * 0.004, 0.001 + (i % 4) * 0.002, -52 - i,
            nick=False, host='wiz_%06x' % (0xa1b2c3 + i * 7919), vendor='WiZ Connected Lighting Company Limited' if i % 2 else '', ntype=60 if i % 5 == 0 else 0, vc='udhcp 1.24.2')
if SCN == 'nodecrowd':   # 20 clients, half of them behind the node, several TVs and appliances: a crowded expanded map
    DEVICES[:] = [d for d in DEVICES if d[2] == 'wired']
    for i, (nm, where, band, d, u, rssi) in enumerate([
            ('Work MacBook', 'router', '5', 0.007, 0.006, -55), ('Echo Studio', 'router', '5', 0.002, 0.001, -50),
            ('Studio Mac', 'router', '5', 0.006, 0.002, -49), ('ems-esp-boiler', 'router', '2.4', 0.001, 0.0, -60),
            ('Desktop PC', 'router', '5', 0.002, 0.001, -75), ('Philips Air', 'router', '2.4', 0.001, 0.0, -28),
            ('Apple Watch Ultra', 'router', '5', 0.001, 0.0, -64), ('Lounge TV', 'router', '5', 0.001, 0.0, -43),
            ('Roborock S5 Max', 'router', '2.4', 0.001, 0.0, -56),
            ('Bedroom TV', 'node', '5', 0.003, 0.002, -64), ('tado-bridge-x', 'node', '2.4', 0.002, 0.0, -43),
            ('', 'node', '2.4', 0.002, 0.0, -58), ('Bedroom Fire TV', 'node', '5', 0.005, 0.008, -62),
            ('iPhone', 'node', '5', 0.002, 0.0, -57), ('Govee smart led strip', 'node', '2.4', 0.002, 0.0, -54),
            ('Guest iPhone 13 Pro Max', 'node', '5', 0.002, 0.0, -70), ('BOSCH-WAV28K40GB-AB12CD3456', 'node', '2.4', 0.001, 0.0, -60),
            ('Lounge AC', 'node', '2.4', 0.002, 0.0, -53), ('Kids TV', 'node', '5', 0.002, 0.0, -59)]):
        dev('02:CC:00:00:04:%02X' % i, nm, where, band, d, u, rssi, nick=bool(nm), **({} if nm else {'vendor': 'Signify B.V.'}))
if SCN == 'house':   # a whole house: 27 clients, 15 of them behind the node (nine bulbs, three TVs), a dozen on the router: the most crowded map
    DEVICES = []
    dev('02:CC:00:00:04:00', 'Loft NAS', 'wired', 'eth5', 0.11, 1.2, None)
    for i, (nm, where, band, d, u, rssi) in enumerate([
            ('Office iMac', 'router', '5', 0.217, 8.2, -45), ('Lounge TV', 'router', '5', 0.004, 0.003, -43),
            ('Kitchen Echo Dot', 'router', '5', 0.004, 0.001, -53), ('Landing purifier', 'router', '2.4', 0.002, 0.0, -36),
            ('Gaming PC', 'router', '5', 0.002, 0.0, -77), ('iPhone 15', 'router', '5', 0.002, 0.0, -44),
            ('Pixel 8a', 'router', '5', 0.003, 0.001, -58), ('Nest thermostat', 'router', '2.4', 0.002, 0.001, -54),
            ('boiler-gateway', 'router', '2.4', 0.002, 0.003, -61), ('Porch bulb', 'router', '2.4', 0.004, 0.002, -47),
            ('Garden bulb', 'router', '2.4', 0.006, 0.006, -60),
            ('Den TV', 'node', '5', 1.1, 1.2, -63), ('Nursery TV', 'node', '5', 0.005, 0.0, -58), ('Spare Room TV', 'node', '5', 0.003, 0.001, -61),
            ('Work laptop', 'node', '5', 0.085, 0.085, -43), ('Galaxy A55', 'node', '5', 0.005, 0.0, -55), ('Robot vacuum', 'node', '2.4', 0.006, 0.007, -58)]
            + [('Landing bulb %d' % k, 'node', '2.4', 0.003 + k * 0.001, 0.002 + (k % 3) * 0.002, -42 - k * 2) for k in (1, 2, 3, 4, 5, 7, 8, 10, 11)], 1):
        dev('02:CC:00:00:04:%02X' % i, nm, where, band, d, u, rssi)
if SCN == 'crowd':   # a real-world crowd: 28 clients, many quiet and unnamed, half of them on the node
    for i, (nm, where, band, host, vendor) in enumerate([
            ('Work MacBook', 'router', '5', '', ''), ('', 'router', '2.4', '', ''), ('LGwebOSTV', 'router', '5', 'LGwebOSTV', ''),
            ('', 'node', '5', 'amazon-1a2b3c4d5', 'Amazon Technologies Inc.'), ('', 'router', '5', 'amazon-9f8e7d6c5', 'Amazon Technologies Inc.'),
            ('Studio Mac', 'router', '5', 'Mac-Studio', ''), ('ems-esp-boiler', 'node', '2.4', 'ems-esp', 'Espressif Inc.'),
            ('tado-bridge-x', 'node', '2.4', 'tado-bridge-x', ''), ('Philips Air', 'node', '2.4', 'mxchip', 'Shanghai MXCHIP Information Technology Co., Ltd.'),
            ('', 'node', '2.4', '', 'Beijing Xiaomi Mobile Software Co., Ltd'), ('', 'node', '5', '', ''), ('', 'node', '2.4', '', ''),
            ('Lounge Daikin AC', 'node', '2.4', 'Client', 'Murata Manufacturing Co., Ltd.'), ('', 'router', '2.4', 'L630', ''), ('', 'node', '2.4', '', '')]):
        dev('02:CC:00:00:03:%02X' % i, nm, where, band, 0.002 + (i % 4) * 0.004, 0.001 + (i % 3) * 0.002, -44 - i * 2,
            nick=bool(nm), **({'host': host} if host else {}), **({'vendor': vendor} if vendor else {}))
if SCN == 'hostile':   # names that look like HTML (host names, makers): the page must show them as text and never run them
    dev('02:CC:00:00:05:01', 'Tom\'s "test" & co', 'router', '5', 9.0, 1.0, -55, host='<b>bold</b>', vendor='<img src=x onerror="window.__xss=1">', vc='<i>vc</i>')
    dev('02:CC:00:00:05:02', '', 'node', '2.4', 0.01, 0.01, -60, nick=False, host='<svg/onload=window.__xss=2>', vendor='"><script>window.__xss=3</script>')
    for i in range(10):
        dev('02:CC:00:00:05:%02X' % (i + 3), '', 'router', '2.4', 0.001, 0.001, -70 - i, nick=False, host='<u>q%d</u>' % i, vendor='<a href=javascript:window.__xss=4>x</a>')
ZOO = [('Garage desktop', 'desktop'), ('Mac mini', 'mac'), ('Work laptop', 'laptop'), ('Pixel 9', 'phone'), ('Kindle', 'tablet'), ('Sport watch', 'watch'), ('Office printer', 'printer'), ('Lounge TV', 'tv'),
       ('Apple TV', 'streamer'), ('Kitchen speaker', 'speaker'), ('Lounge soundbar', 'soundbar'), ('PlayStation 5', 'console'), ('Attic NAS', 'nas'), ('Garden camera', 'camera'), ('Front doorbell', 'doorbell'), ('Porch lock', 'lock'),
       ('Hall thermostat', 'thermostat'), ('Desk lamp', 'light'), ('Zigbee hub', 'hub'), ('Bedroom AC', 'air'), ('Robot vacuum', 'vacuum'), ('Washing machine', 'washer'), ('Heater plug', 'plug'), ('Leak sensor', 'sensor'),
       ('Tasmota relay', 'iot'), ('Mystery box', 'generic'), ('Fire TV Stick', 'stick'), ('Echo Studio', 'smartspeaker'), ('Raspberry Pi', 'pi'),
       ('Air purifier', 'purifier'), ('Hall light switch', 'wallswitch'), ('Front door sensor', 'contact'),
       ('Tumble dryer', 'dryer'), ('Kitchen dishwasher', 'dishwasher'), ('Kitchen fridge', 'appliance'), ('Study iMac', 'mac')]
NEWER = [('Driveway charger', 'charger'), ('Tesla Model Y', 'car'), ('Fronius inverter', 'solar'), ('Automower', 'mower'), ('Quest 3', 'vr'),
         ('Lounge projector', 'projector'), ('Garage door', 'garage'), ('Bambu printer', 'printer3d'), ('Kitchen Echo Show', 'display'),
         ('Bedroom blinds', 'blinds'), ('Garden sprinkler', 'sprinkler'), ('Cat feeder', 'pet'), ('Peloton', 'fitness'),
         ('Desk LED strip', 'strip'), ('Gas boiler', 'boiler')]
ZOO += NEWER
if SCN == 'newer':   # the newer kinds together, for a look at their drawings
    DEVICES = []
    for i, (nm, kind) in enumerate(NEWER):
        where, band = [('router', '5'), ('router', '2.4'), ('router', '5'), ('node', '5'), ('node', '2.4'), ('wired', 'eth4'), ('router', '5')][i % 7]
        if where == 'wired' and i > 6: where, band = 'node', '5'
        dev('02:CC:00:00:05:%02X' % i, nm, where, band, 6.0 + i * 1.3, 0.8 + i / 3, None if where == 'wired' else -48 - i)
if SCN.startswith('kinds'):   # kinds1..kinds6: every kind of device on a stand, nine at a time
    n = int(SCN[5:] or 1) - 1
    DEVICES = []
    for i, (nm, kind) in enumerate(ZOO[n * 9:n * 9 + 9]):
        where, band = [('router', '5'), ('router', '5'), ('router', '2.4'), ('router', '5'), ('wired', 'eth5'), ('wired', 'eth4'), ('node', '5'), ('node', '5'), ('node', '2.4')][i]
        dev('02:CC:00:00:04:%02X' % (n * 9 + i), nm, where, band, 8.0 + i, 1.0 + i / 4, None if where == 'wired' else -50 - i)
if SCN == 'busy':
    for i in range(14):
        DEVICES.append(('02:CC:00:00:01:%02X' % i, ['Phone', 'Bulb', 'Plug', 'Tablet', 'Laptop', 'Speaker', 'Camera'][i % 7] + ' %d' % (i + 1),
                        'router' if i % 3 else 'node', '2.4' if i % 2 else '5', 0.5 + (i % 5) * 1.7, 0.1 + (i % 3) * 0.4, -50 - i))
if SCN == 'wired':   # four devices behind one managed switch on LAN 1 (it has an address too), one on the node's own LAN port, a phone on the node's guest network
    dev('02:CC:00:00:06:07', 'Switch-01', 'wired', 'eth4', 0.01, 0.01, None)
    dev('02:CC:00:00:06:01', 'Game PC', 'wired', 'eth4', 14.0, 2.0, None)
    dev('02:CC:00:00:06:02', 'Streaming box', 'wired', 'eth4', 8.0, 0.3, None)
    dev('02:CC:00:00:06:03', 'Backup NAS', 'wired', 'eth4', 0.4, 6.0, None)
    dev('02:CC:00:00:06:04', 'Media NAS', 'wired', 'eth4', 3.0, 0.2, None)
    dev('02:CC:00:00:06:05', 'Pi-hole', 'nodewired', 'eth3', 12.0, 1.0, None)
    dev('02:CC:00:00:06:06', 'Visitor phone', 'node', '5', 1.2, 0.2, -63, ifn='wl1.2')
if SCN == 'speedtest':   # a speed test on one laptop: a river far thicker than everything else
    DEVICES.append(('02:CC:00:00:01:40', 'Speed test laptop', 'router', '5', 880.0, 42.0, -46))
if SCN == 'quiet':
    DEVICES = [(m, n, w, b, d * 0.003, u * 0.003, r) for (m, n, w, b, d, u, r) in DEVICES]
if SCN == 'nonode':
    DEVICES = [d for d in DEVICES if d[2] != 'node']
# Nodes on a switch (meshswitch: three nodes on an unmanaged switch on the router's LAN 2; meshswitch1: one device on that switch
# too; meshswitch2: two, and a NAS on LAN 4; meshchain: two nodes, the second wired behind the first; meshnokey: one not read)
MESH = SCN in ('meshswitch', 'meshswitch1', 'meshswitch2', 'meshchain', 'meshnokey')
MESH_NODES = [('02:10:00:00:07:01', 'Annex', 'RT-AX58U', '192.168.50.31'), ('02:10:00:00:07:02', 'Kitchen', 'RT-AX58U', '192.168.50.32'),
              ('02:10:00:00:07:03', 'Master Bedroom', 'RT-AX58U', '192.168.50.33')][:2 if SCN == 'meshchain' else 3]
if MESH:
    DEVICES = [('02:CC:00:00:0F:00', 'iPhone 15', 'router', '5', 4.0, 0.5, -50), ('02:CC:00:00:0F:01', 'Office laptop', 'router', '5', 12.0, 1.5, -45),
               ('02:CC:00:00:0F:02', 'Coffee machine', 'router', '2.4', 0.01, 0.01, -60)]
    for k, (nm, alias, model, ip) in enumerate(MESH_NODES):
        for j, (dn, band, d, u) in enumerate([('TV', '5', 6.0 - k, 0.3), ('iPad', '5', 1.2 + k, 0.2), ('sensor', '2.4', 0.01, 0.01)]):
            DEVICES.append(('02:CC:00:00:0F:%02X' % (3 + 3 * k + j), '%s %s' % (alias, dn), 'mesh%d' % k, band, d, u, -50 - 4 * j - k))
    if SCN == 'meshswitch1':   # one device on the switch with the nodes: it keeps its own name and figure
        DEVICES += [('02:CC:00:00:06:0A', 'Garage PC', 'wired', 'eth3', 3.0, 0.4, None)]
    if SCN == 'meshswitch2':
        DEVICES += [('02:CC:00:00:06:0A', 'Garage PC', 'wired', 'eth3', 3.0, 0.4, None), ('02:CC:00:00:06:0B', 'Media NAS', 'wired', 'eth3', 0.8, 5.0, None),
                    ('02:CC:00:00:06:0C', 'Loft NAS', 'wired', 'eth5', 1.0, 2.0, None)]


def sample_mesh(seq):
    t = time.time() - T0
    wrow = lambda ifn, band, mac, d, u, rssi, k: [ifn, band, mac, counter(d, t, k, 9e9), counter(u, t, k + 50, 1e9), rssi, 600, 600, 5000, 0, 'ax', 2, 80]
    sta = [wrow('eth7' if b == '5' else 'eth6', b, m, d, u, r, 400 + i) for i, (m, n, w, b, d, u, r) in enumerate(DEVICES) if w == 'router']
    own = []   # each node's own figures: its clients, and with the node behind it (meshchain) that one's too
    for k, (nm, alias, model, ip) in enumerate(MESH_NODES):
        cl = [x for x in DEVICES if x[2] == 'mesh%d' % k]
        own.append((cl, sum(x[4] for x in cl) + 0.05, sum(x[5] for x in cl) + 0.02))
    nodes, macs, port = [], [], {}
    for k, (nm, alias, model, ip) in enumerate(MESH_NODES):
        cl, d, u = own[k]
        behind = SCN == 'meshchain' and k == 0
        if behind:   # the second node is on its LAN port: its traffic goes through this one
            d += own[1][1]; u += own[1][2]
        read = not (SCN == 'meshnokey' and k == 1)
        n = {'mac': nm, 'ip': ip, 'model': model, 'alias': alias, 'sta': '', 'state': 'ok' if read else 'nokey', 'up': '%.2f' % (30000.0 + k * 7 + t) if read else None,
             'c': [wrow('wl1.1' if b == '5' else 'wl0.1', b, m, dd, uu, r, 500 + 20 * k + j) for j, (m, nn, w, b, dd, uu, r) in enumerate(cl)] if read else []}
        if read:
            n['u'] = [['eth0', counter(d, t, 600 + k, 4e8), counter(u, t, 610 + k, 6e7)]]
            n['n'] = [['wl0.1', 'Home', 0], ['wl1.1', 'Home', 0]]
            if behind:
                n['w'] = [['eth3', 1, 1000, counter(own[1][2], t, 620, 5e7), counter(own[1][1], t, 621, 3e8)]]
                n['m'] = [['eth3', MESH_NODES[1][0]]] + [['eth3', x[0]] for x in own[1][0]]
        nodes.append(n)
        if not (SCN == 'meshchain' and k == 1):
            port['eth3'] = (port.get('eth3', (0.0, 0.0))[0] + d, port.get('eth3', (0.0, 0.0))[1] + u)
        macs.append(['eth3', nm])
        macs += [['eth3', x[0]] for x in cl]
    for (m, nn, w, b, d, u, r) in DEVICES:
        if w == 'wired':
            macs.append([b, m])
            port[b] = (port.get(b, (0.0, 0.0))[0] + d, port.get(b, (0.0, 0.0))[1] + u)
    tot_d = sum(x[4] for x in DEVICES) + 0.2
    tot_u = sum(x[5] for x in DEVICES) + 0.1
    ifs = [['eth0', counter(max(tot_d - 20.0, 0.01), t, 700, 2.9e10), counter(max(tot_u - 3.0, 0.01), t, 701, 7.8e9)]]
    for k, (p, (d, u)) in enumerate(sorted(port.items())):
        ifs.append([p, counter(u, t, 710 + k, 7.8e7), counter(d, t, 720 + k, 4.6e8)])
    for p in ('eth1', 'eth2', 'eth4', 'eth5'):
        if p not in port:
            ifs.append([p, '0', '0'])
    return {'v': 1, 'seq': seq, 'up': '%.2f' % (25588.76 + t), 'epoch': int(time.time()), 'ms': 41, 'router': {'model': 'RT-AX86U', 'fw': '3004.388.13_0', 'load': '1.39'},
            'interval': 2, 'nodes_mode': 'on', 'wan': 'eth0', 'ports': ['eth4', 'eth3', 'eth2', 'eth1', 'eth5'], 'own': OWN,
            'links': [['eth0', 1, 1000]] + [[p, 1 if p in port else 0, 1000 if p in port else -1] for p in ('eth1', 'eth2', 'eth3', 'eth4', 'eth5')],
            'macs': macs, 'ifs': ifs, 'sta': sta, 'nodes': nodes, 'nets': [['eth6', 'Home', 1], ['eth7', 'Home', 1]]}


# Ordinary made-up devices get addresses from the IEEE documentation range 00:00:5E:00:53:xx (RFC 7042). A
# 02:... address is locally administered, which the page reads as a private (randomised) Wi-Fi address; the
# fixtures' private ones start 06:, 0A: or 0E: and are kept as they are.
def _doc(mac):
    if not mac.startswith('02:CC:'):
        return mac
    hi, lo = int(mac[12:14], 16), int(mac[15:17], 16)
    return '00:00:5E:00:53:%02X' % ({0: 0x00, 1: 0x60, 2: 0x80, 3: 0xA0, 4: 0xC0, 5: 0xE0, 6: 0x30, 15: 0xF0}[hi] + lo)
DEVICES = [(_doc(d[0]),) + tuple(d[1:]) for d in DEVICES]
X = {_doc(m): x for m, x in X.items()}
assert len(set(d[0] for d in DEVICES)) == len(DEVICES)
NODE_ON = SCN not in ('nonode',)
NODE_STATE = {'nokey': 'nokey', 'offline': 'down', 'hostile': 'nokey'}.get(SCN, 'ok')   # hostile: the page lists the node's clients from the AiMesh client list
NODE_ONLINE = SCN != 'offline'
WEAK = SCN == 'weak'
LIVES = []
THEME = os.environ.get('AR_THEME', '') if os.environ.get('AR_THEME', '') in ('rog', 'tuf') else ''
LOGOUT = int(os.environ['AR_LOGOUT']) if os.environ.get('AR_LOGOUT', '').isdigit() else 0


def wobble(k, t):
    return 1 + 0.12 * math.sin(1.3 * t / 2 + k * 1.7) + 0.05 * math.sin(0.41 * t / 2 + k * 0.9)


def counter(rate_mbps, t, k, base):
    # integral of the wobbling rate, so consecutive samples give realistic varying rates
    steps = int(t * 2)
    total = sum(rate_mbps * wobble(k, s / 2.0) for s in range(steps)) * 0.5
    return str(int(base + total * 1e6 / 8))


def sample(seq):
    if MESH:
        return sample_mesh(seq)
    t = time.time() - T0
    up = 25588.76 + t
    sta, node_c = [], []
    nd = nu = 0.0
    for k, (mac, name, where, band, d, u, rssi) in enumerate(DEVICES):
        if where == 'nodewired':   # on the node's LAN port: in its backhaul
            nd += d; nu += u
        if where in ('wired', 'nodewired'):
            continue
        if where == 'node' and SCN == 'offline':
            continue
        # ... connected s, idle s, then what wl sta_info says about the client: Wi-Fi standard, streams, channel width
        row = ['eth7' if band == '5' else 'eth6', band, mac, counter(d, t, k, 9e9), counter(u, t, k + 50, 1e9), rssi, 864 if band == '5' else 144, 650 if band == '5' else 72,
               4000 + k * 1700, k % 5 * 40, ['ax', 'ac', 'ax', 'n'][k % 4] if band == '5' else ['n', 'ax'][k % 2], 2 if band == '5' else 1, 80 if band == '5' else 20]
        if where == 'node':
            row[0] = X.get(mac, {}).get('ifn') or ('wl1.1' if band == '5' else 'wl0.1')
            node_c.append(row)
            nd += d; nu += u
        else:
            sta.append(row)
    WIREDBH = SCN == 'wired'   # the node on an Ethernet backhaul: the router's LAN 2 (eth3)
    if NODE_ON and NODE_ONLINE and not WIREDBH:
        sta.append(['eth7', '5', '02:10:00:00:00:84', counter(nd * 1.02 + 0.05, t, 90, 9e9), counter(nu * 1.02 + 0.03, t, 91, 1e9),
                    -78 if WEAK else -52, 144 if WEAK else 516, 459, 25793, 0])
        sta.append(['eth6', '2.4', '02:10:00:00:00:81', counter(0.02, t, 92, 3e7), counter(0.004, t, 93, 9e5), -44, 229, 195, 25763, 0])
    wired = [d for d in DEVICES if d[2] == 'wired']
    tot_d = sum(d[4] for d in DEVICES if d[2] != 'node' or (NODE_ONLINE and NODE_ON)) + 0.05
    tot_u = sum(d[5] for d in DEVICES if d[2] != 'node' or (NODE_ON and NODE_ONLINE))
    local = 38.0 if SCN not in ('quiet',) else 0.1
    ifs = [['eth0', counter(max(tot_d - local, 0.01), t, 200, 2.9e10), counter(max(tot_u - local, 0.01), t, 201, 7.8e9)]]
    per = {}   # a port's counters: every device on it (a switch's) together
    for (mac, name, where, port, d, u, rssi) in wired:
        pd, pu = per.get(port, (0.0, 0.0)); per[port] = (pd + d, pu + u)
    for k, (port, (d, u)) in enumerate(sorted(per.items())):
        ifs.append([port, counter(u, t, 210 + int(port[3:]), 7.8e7), counter(d, t, 211 + int(port[3:]), 4.6e8)])
    if WIREDBH:
        ifs.append(['eth3', counter(nu, t, 250, 6e7), counter(nd, t, 251, 4e8)])
    for p in ('eth1', 'eth2') + (() if WIREDBH else ('eth3',)) + (() if any(d[3] == 'eth4' for d in DEVICES) else ('eth4',)):
        ifs.append([p, '0', '0'])
    ifs.append(['wds0.0.1', '670308', '19215137'])
    ifs.append(['wds1.0.1', counter(nu, t, 220, 9.6e8), counter(nd, t, 221, 9.7e9)])
    nodes = []
    if NODE_ON:
        nodes.append({'mac': NODE, 'ip': '192.168.50.10', 'model': 'RP-AX56', 'alias': 'Hall', 'sta': '02:10:00:00:00:81 02:10:00:00:00:84',
                      'state': NODE_STATE if NODE_ONLINE else 'down', 'up': ('%.2f' % (35054.41 + t)) if NODE_STATE == 'ok' and NODE_ONLINE else None,
                      'c': node_c if NODE_STATE == 'ok' and NODE_ONLINE else []})
        nw = [d for d in DEVICES if d[2] == 'nodewired']
        if nw and NODE_STATE == 'ok' and NODE_ONLINE:   # its LAN port (eth3) and its uplink's port (eth0, a Wi-Fi backhaul: down), and its networks
            nodes[0].update({'w': ([] if WIREDBH else [['eth0', 0, 0, '0', '0']]) + [['eth3', 1, 1000, counter(sum(d[5] for d in nw), t, 240, 5e7), counter(sum(d[4] for d in nw), t, 241, 3e8)]],
                             'm': [['eth3', d[0]] for d in nw],
                             'n': [['eth1', 'Home', 1], ['wl0.1', 'Home', 0], ['wl1.1', 'Home', 0], ['wl1.2', 'Guests', 0]]})
            if WIREDBH:   # its own count of its wired uplink (its WAN port, eth0)
                nodes[0]['u'] = [['eth0', counter(nd, t, 252, 4e8), counter(nu, t, 253, 6e7)]]
    if SCN == 'mesh4':   # three more nodes, each with one device: Office busy, Loft a little, Garage idle
        for k, (alias, rate) in enumerate([('Office', 30.0), ('Garage', 0.2), ('Loft', 8.0)], 1):
            bh = '02:10:00:00:00:A%d' % k
            sta.append(['eth7', '5', bh, counter(rate * 1.02 + 0.05, t, 300 + k, 9e9), counter(rate * 0.1, t, 310 + k, 1e9), -55, 864, 864, 25000, 0])
            nodes.append({'mac': '02:10:00:00:00:9%d' % k, 'ip': '192.168.50.2%d' % k, 'model': ['RT-AC86U', 'ZenWiFi_XD6', 'RP-AX58'][k - 1], 'alias': alias, 'sta': bh,
                          'state': 'ok', 'up': '%.2f' % (30000.0 + t),
                          'c': [['wl1.1', '5', '02:CC:00:00:01:%02d' % k, counter(rate, t, 320 + k, 9e9), counter(rate * 0.1, t, 330 + k, 1e9), -58, 600, 600, 5000, 0, 'ax', 2, 80]]})
    rt = {'model': 'RT-AX86U', 'fw': '3004.388.13_0', 'load': '1.39'}
    if SCN == 'mesh4':   # the router's own AiMesh location, set on the AiMesh page
        rt['alias'] = 'Living room'
    return {'v': 1, 'seq': seq, 'up': '%.2f' % up, 'epoch': int(time.time()), 'ms': 41, 'router': rt,
            'interval': 2, 'nodes_mode': 'on', 'wan': 'eth0', 'ports': ['eth4', 'eth3', 'eth2', 'eth1', 'eth5'], 'own': OWN,
            'links': [['eth0', 1, 1000], ['eth4', 1 if any(d[3] == 'eth4' for d in DEVICES) else 0, 1000 if any(d[3] == 'eth4' for d in DEVICES) else -1], ['eth3', 1 if WIREDBH else 0, 1000 if WIREDBH else -1], ['eth2', 0, -1], ['eth1', 0, -1], ['eth5', 1, 2500]],
            'macs': [[d[3], d[0]] for d in wired] + ([['eth3', NODE]] if WIREDBH else []), 'ifs': ifs, 'sta': sta, 'nodes': nodes,
            'nets': [['eth6', 'Home', 1], ['eth7', 'Home', 1], ['wl0.1', 'Guests', 0], ['wl1.1', 'Guests', 0]]}


def names():
    cl = {NODE: {'2G': {}, '5G': {}}}
    for (mac, name, where, band, d, u, rssi) in DEVICES:
        if where == 'node':
            cl[NODE]['2G' if band == '2.4' else '5G'][mac] = {'ip': '192.168.50.%d' % (int(mac[-2:], 16) + 100), 'rssi': str(rssi)}
    if SCN == 'hostile':   # a client-list key that isn't a MAC address, as a hostile or imitated node could report
        cl[NODE]['2G']['"><img src=x onerror="window.__xss=5">'] = {'ip': '192.168.50.250', 'rssi': '-40'}
    custom = ''.join('<%s>%s>0>%d>>' % (n, m, X.get(m, {}).get('ctype', 0)) for (m, n, w, b, d, u, r) in DEVICES if X.get(m, {}).get('nick', True))
    custom += ''.join('<%s>%s>0>%d>>' % (x['nickonly'], m, x.get('ctype', 0)) for m, x in X.items() if 'nickonly' in x)
    if SAVED['custom'] is not None:   # the page renamed something: the router's client list as it saved it
        custom = SAVED['custom']
    leases = '|'.join('%d %s 192.168.50.%d %s 01:%s' % (int(time.time()) + 79000 - i * 3000, m.lower(), 20 + i, x['host'], m.lower()) for i, (m, x) in enumerate(X.items()) if x.get('host'))
    nmp = {m: {'mac': m, 'name': x.get('host', ''), 'vendor': x.get('vendor', ''), 'vendorclass': x.get('vc', ''), 'type': x.get('ntype', 0), 'os_type': x.get('os', 0)}
           for m, x in X.items() if any(k in x for k in ('ntype', 'vendor', 'vc', 'os', 'nickonly'))}
    # Details: a reservation for the first device, ARP entries for the rest without a lease, and IPv6 neighbours
    # (documentation prefix 2001:db8::/32, RFC 3849)
    macs = [d[0] for d in DEVICES]
    fixed = '<%s>192.168.50.2>>' % macs[0] if macs else ''
    arp = ''.join('%s 192.168.50.%d|' % (m.lower(), 100 + i) for i, m in enumerate(macs) if not X.get(m, {}).get('host'))
    n6 = ''.join('%s 2001:db8::%x|%s fe80::%x|' % (m.lower(), 0x100 + i, m.lower(), 0x200 + i) for i, m in enumerate(macs[:6]))
    return {'custom': custom, 'leases': leases, 'nmp': nmp, 'cl': cl, 'fixed': fixed, 'arp': arp, 'n6': n6}


SAVED = {'custom': None, 'posts': [], 'cltok': None, 'resumed': False, 'names_off': False}   # what the page saved, as the router would keep it


class H(BaseHTTPRequestHandler):
    seq = 0

    def log_message(self, *a):
        pass

    def send(self, body, ctype='text/html; charset=utf-8', code=200):
        b = body.encode('utf-8')
        self.send_response(code)
        self.send_header('Content-Type', ctype)
        self.send_header('Content-Length', str(len(b)))
        self.end_headers()
        self.wfile.write(b)

    def do_GET(self):
        path = self.path.split('?')[0]
        if path in ('/', '/user1.asp'):
            page = open(ASP, encoding='utf-8').read()
            page = page.replace('<% nvram_get("productid"); %>', 'RT-AX86U')   # what the router fills in
            page = re.sub(r'<%.*?%>', '', page)
            return self.send(page)
        if path == '/_lives':       # for the tests: when the page fetched its samples (seconds since the server started)
            return self.send(json.dumps(LIVES), 'application/json')
        if path == '/ext/arteria/live.htm':
            LIVES.append(round(time.time() - T0, 3))
            if SCN == 'overload' and not SAVED['resumed']:   # the router paused sampling to leave itself alone (arteria.sh's load guard)
                return self.send(json.dumps({'v': 1, 'paused': 'load', 'epoch': int(time.time()), 'load': '14.20', 'cpus': 4, 'mem': 180}), 'text/html')
            if SCN == 'dead' or SAVED.get('live_off'):   # nothing comes back: the sampler never started, or stopped (/_set/live_off/1)
                return self.send('not found', code=404)
            H.seq += 1
            return self.send(json.dumps(sample(H.seq)), 'text/html')
        if path == '/_posts':       # for the tests: how many times the page asked the router for something
            return self.send(json.dumps(len(SAVED['posts'])), 'application/json')
        if path == '/ext/arteria/names.htm':
            if SAVED['names_off']:   # for the tests: names.htm missing (or broken)
                return self.send('not found', code=404)
            return self.send(json.dumps(names()), 'text/html')
        if path == '/ext/arteria/clist.htm':   # the router's client list as it is now, with the token the page asked with
            if SAVED['cltok'] is None:
                return self.send('not found', code=404)
            return self.send(json.dumps({'tok': SAVED['cltok'], 'custom': names()['custom']}), 'text/html')
        if path.startswith('/_set/'):   # for the tests: /_set/resumed/1 (a paused router samples again), /_set/names_off/1
            k, v = path.split('/')[2:4]
            SAVED[k] = v == '1'
            return self.send('ok', 'text/plain')
        if path == '/_custom':   # for the tests: the router's client list as it is now
            return self.send(json.dumps(names()['custom']), 'application/json')
        if path == '/state.js' and (THEME or LOGOUT):
            js = 'var %s_support = true;\n' % THEME if THEME else ''   # the firmware's theme on ROG and TUF models (AR_THEME=rog or tuf)
            if LOGOUT:   # its Auto Logout (AR_LOGOUT=ticks): a count down from the page's load, 0: none, 1: off to Logout.asp
                js += ('var AUTOLOGOUT_MAX_MINUTE = %d;\n'
                       'window.addEventListener("load", function () { (function tick() {\n'
                       '  if (AUTOLOGOUT_MAX_MINUTE == 1) location = "Logout.asp";\n'
                       '  if (AUTOLOGOUT_MAX_MINUTE != 0) AUTOLOGOUT_MAX_MINUTE--;\n'
                       '  setTimeout(tick, 200); })(); });\n') % LOGOUT
            return self.send(js, 'application/javascript')
        if path == '/Logout.asp':
            return self.send('<html><body>Logged out</body></html>')
        if path.endswith('.js'):
            return self.send('', 'application/javascript')
        if path.endswith('.css'):
            return self.send('body.bg{background:#21333e;color:#fff;font-family:Arial} .formfonttitle{font-size:16px;font-weight:bold;color:#fff} .formfontdesc{color:#fff;font-size:12px}', 'text/css')
        return self.send('not found', code=404)

    def do_POST(self):
        n = int(self.headers.get('Content-Length') or 0)
        form = urllib.parse.parse_qs(self.rfile.read(n).decode('utf-8'), keep_blank_values=True)
        acts = form.get('action_script', [''])[0].split(';')
        # the router's settings handler: a known setting posted with action_mode=apply is saved; saveNvram commits it
        if 'custom_clientlist' in form and form.get('action_mode', [''])[0] == 'apply' and 'saveNvram' in acts:
            SAVED['custom'] = form['custom_clientlist'][0]
        for a in acts:   # the page asks for the router's current client list before it renames a device
            if re.fullmatch(r'start_arteriacl[0-9]{1,12}', a):
                SAVED['cltok'] = a[len('start_arteriacl'):]
        SAVED['posts'].append(acts)
        return self.send('<html></html>')


if __name__ == '__main__':
    print('Arteria preview (%s) on http://localhost:%d/user1.asp' % (SCN, PORT))
    ThreadingHTTPServer(('127.0.0.1', PORT), H).serve_forever()
