# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  param {
    $interface = 'eth0',
    $ip_address = '192.168.1.10',
    $netmask = '255.255.255.0',
    $gateway = '192.168.1.1',
    $dns_servers = ['8.8.8.8', '8.8.4.4']
  }

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Exec['restart-networking']
  }

  # Install required network packages
  package { 'network-manager':
    ensure => installed,
  }

  # Restart networking service after changes
  exec { 'restart-networking':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp'),
    require => Package['net-tools'],
  }

  # Set hostname if provided
  define set_hostname(String $hostname) {
    file { '/etc/hostname':
      ensure  => file,
      content => "${hostname}\n",
      require => Package['hostname'],
    }
    
    exec { "set-hostname-${hostname}":
      command     => "hostnamectl set-hostname ${hostname}",
      refreshonly => true,
      require     => File['/etc/hostname'],
    }
  }
}