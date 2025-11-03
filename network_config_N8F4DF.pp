# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = '192.168.1.100',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # For RedHat-based systems
  file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
    ensure  => file,
    content => template('puppet_network_config/rh_interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['initscripts'],
    notify  => Service['network'],
  } ->

  # Configure DNS
  file { '/etc/resolv.conf':
    ensure  => file,
    content => template('puppet_network_config/resolv.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure hostname
  file { '/etc/hostname':
    ensure  => file,
    content => $facts['hostname'],
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Install required packages
  package { ['network-manager', 'net-tools']:
    ensure => installed,
  }

  # Ensure network service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [Package['network-manager']],
  }
}

# Template for interface configuration (Debian/Ubuntu)
# File: /etc/puppetlabs/code/environments/production/modules/puppet_network_config/templates/interface.erb
# Content:
# auto <%= @interface %>
# iface <%= @interface %> inet static
# address <%= @ip_address %>
# netmask <%= @netmask %>
# gateway <%= @gateway %>

# Template for interface configuration (RedHat/CentOS)
# File: /etc/puppetlabs/code/environments/production/modules/puppet_network_config/templates/rh_interface.erb
# Content:
# DEVICE=<%= @interface %>
# BOOTPROTO=static
# IPADDR=<%= @ip_address %>
# NETMASK=<%= @netmask %>
# GATEWAY=<%= @gateway %>
# ONBOOT=yes

# Template for resolv.conf
# File: /etc/puppetlabs/code/environments/production/modules/puppet_network_config/templates/resolv.erb
# Content:
# <% @dns_servers.each do |server| -%>
# nameserver <%= server %>
# <% end -%>
# search <%= @facts['domain'] %>