# require 'set' TODO: refactor to this
# Default attributes

# general
default['redborder']['cdomain'] = 'redborder.cluster'
default['redborder']['organization_uuid'] = nil
default['redborder']['organizations'] = []
default['redborder']['locations'] = %w(namespace namespace_uuid organization organization_uuid service_provider service_provider_uuid deployment deployment_uuid market market_uuid campus campus_uuid building building_uuid floor floor_uuid)
default['redborder']['repo'] = {}
default['redborder']['repo']['version'] = nil

default['redborder']['ips']['insecure'] = true

# common
default[:redborder][:watchdog][:service] = 'watchdog'
# watchdog max-load-1/5/15 = cpus * factor, never below the historic 24/18/15 (a fixed 24 is a lot for
# 4 cpus and too little for 32)
default['redborder']['watchdog']['load_per_cpu'] = { '1' => 6, '5' => 4, '15' => 3 }
default['redborder']['watchdog']['min_load'] = { '1' => 24, '5' => 18, '15' => 15 }
default[:redborder][:smtp][:service] = 'postfix'
default[:redborder][:network] = {}
default[:redborder][:network][:configure_routes] = false
default[:redborder][:network][:routes] = {}
default[:redborder][:chef_enabled] = true
default[:redborder]['proxy'] = {}
default[:redborder]['license'] = {}
default[:redborder]['license']['presence'] = false
default[:redborder]['sshd'] = {}
default[:redborder]['sshd']['addkeys'] = true

# chef-client
default['chef-client']['interval'] = 300
default['redborder']['chef_client_interval'] = 300
default['redborder']['force-run-once'] = false
default['chef-client']['splay'] = 100
default['chef-client']['options'] = ''

# Snort
default['redborder']['snort']['service'] = 'snortd'
default['redborder']['snort']['groups']  = {}

# Barnyard2
default['redborder']['barnyard2']['service'] = 'barnyard2'

# default['redborder']['enable_remote_repo'] = false

# Syslog
default['redborder']['rsyslog']['mode'] = 'extended'

# IPS
default['redborder']['ipsrules'] = {}

# memory
default['redborder']['memory_services'] = {}
default['redborder']['memory_services']['barnyard2']          = { 'count': 10, 'memory': 0 }
default['redborder']['memory_services']['redborder-exporter'] = { 'count': 10, 'memory': 0 }
default['redborder']['memory_services']['redborder-monitor']  = { 'count': 5, 'memory': 0 }
default['redborder']['memory_services']['snortd']             = { 'count': 80, 'memory': 0 }
default['redborder']['memory_services']['barnyard2'] = { 'count': 10, 'memory': 0 }
default['redborder']['memory_services']['redborder-monitor'] = { 'count': 5, 'memory': 0, 'max_limit': 500000 }
default['redborder']['memory_services']['snmp'] = { 'count': 5, 'memory': 0, 'max_limit': 10000 }
default['redborder']['memory_services']['snortd'] = { 'count': 10, 'memory': 0 }
default['redborder']['memory_services']['redborder-satellite'] = { 'count': 10, 'memory': 0 }
# Excluded services: chef-client, chrony, rsyslog, snmpd, firewalld

default['redborder']['services'] = {}
default['redborder']['services']['barnyard2'] = true
default['redborder']['services']['chef-client'] = true
default['redborder']['services']['chrony'] = true
default['redborder']['services']['clamav'] = false
default['redborder']['services']['clamav-freshclam'] = false
default['redborder']['services']['redborder-flow-agent'] = true
default['redborder']['services']['firewall'] = true
default['redborder']['services']['redborder-monitor'] = true
default['redborder']['services']['rsyslog'] = true
default['redborder']['services']['snmp'] = true
default['redborder']['services']['snortd'] = true
default['redborder']['services']['redborder-satellite'] = true

default['redborder']['systemdservices']['barnyard2'] = ['barnyard2']
default['redborder']['systemdservices']['chef-client'] = ['chef-client']
default['redborder']['systemdservices']['chrony'] = ['chronyd']
default['redborder']['systemdservices']['clamav'] = ['clamd@scan']
default['redborder']['systemdservices']['clamav-freshclam'] = ['clamav-freshclam']
default['redborder']['systemdservices']['firewall'] = ['firewalld']
default['redborder']['systemdservices']['redborder-flow-agent'] = ['redborder-flow-agent']
default['redborder']['systemdservices']['redborder-monitor'] = ['redborder-monitor']
default['redborder']['systemdservices']['rsyslog'] = ['rsyslog']
default['redborder']['systemdservices']['snmp'] = ['snmpd']
default['redborder']['systemdservices']['snortd'] = ['snortd']
default['redborder']['systemdservices']['redborder-satellite'] = ['redborder-satellite']
