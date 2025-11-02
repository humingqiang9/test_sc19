# Puppet manifest to install Apache web server

class apache_install {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }

  # Allow HTTP traffic through firewall (if using ufw)
  exec { 'allow_apache':
    command     => '/usr/sbin/ufw allow "Apache Full"',
    onlyif      => '/usr/sbin/ufw status | grep -q "Apache Full"',
    subscribe   => Package['apache2'],
  }
}

# Apply the class
include apache_install