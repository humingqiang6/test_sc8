# Puppet class for network configuration
class puppet_network_config (
  String $interface = 'eth0',
  String $ip_address = '192.168.1.10',
  String $netmask = '255.255.255.0',
  String $gateway = '192.168.1.1',
  Array[String] $dns_servers = ['8.8.8.8', '8.8.4.4']
) {
  
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['net-tools'],
    notify  => Exec['restart-networking'],
  }

  # Install required packages
  package { 'net-tools':
    ensure => installed,
  }

  # Restart networking service after changes
  exec { 'restart-networking':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # Configure DNS servers
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
  
  # Manage the main network interface file
  file { '/etc/network/interfaces':
    ensure  => file,
    content => template('puppet_network_config/interfaces.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}

# Alternative implementation using the more modern approach with network module
class puppet_network_config::networkd (
  String $interface = 'eth0',
  String $ip_address = '192.168.1.10',
  String $netmask = '255.255.255.0',
  String $gateway = '192.168.1.1',
  Array[String] $dns_servers = ['8.8.8.8', '8.8.4.4']
) {
  
  # Using systemd-networkd for network configuration
  file { "/etc/systemd/network/${interface}.network":
    ensure  => file,
    content => epp('
      [Match]
      Name = <%= @interface %>

      [Network]
      Address = <%= @ip_address %>/<%= @netmask %>
      Gateway = <%= @gateway %>
      <% @dns_servers.each |String $dns| { -%>
      DNS = <%= $dns %>
      <% } -%>
      '), 
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['systemd'],
    notify  => Service['systemd-networkd'],
  }

  service { 'systemd-networkd':
    ensure  => running,
    enable  => true,
    require => File["/etc/systemd/network/${interface}.network"],
  }
}