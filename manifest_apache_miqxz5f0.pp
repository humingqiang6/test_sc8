# Install and configure Apache HTTP Server

class { 'apache':
  ensure => running,
  enable => true,
}

# Ensure the Apache service is running and enabled
service { 'httpd':
  ensure => running,
  enable => true,
}
