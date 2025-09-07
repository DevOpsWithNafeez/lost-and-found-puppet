class lostandfound::node {
  exec { 'install_nodejs':
    command => '/usr/bin/curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && apt-get install -y nodejs',
    unless  => 'which node',
  }
}
