class lostandfound::deploy {
  package { 'git': ensure => installed }

  exec { 'clone_app':
    command => 'git clone https://github.com/J-S-Nafeez/lost-and-found.git /home/ubuntu/lostandfound',
    cwd     => '/home/ubuntu',
    creates => '/home/ubuntu/lostandfound',
    require => Package['git'],
  }

  exec { 'npm_install':
    command => 'cd /home/ubuntu/lostandfound && npm install',
    cwd     => '/home/ubuntu/lostandfound',
    require => Exec['clone_app'],
  }

  exec { 'install_pm2':
    command => 'npm install -g pm2',
    unless  => 'which pm2',
    require => Package['git'],
  }

  exec { 'start_app':
    command => 'cd /home/ubuntu/lostandfound && pm2 start server.js --name lostandfound',
    cwd     => '/home/ubuntu/lostandfound',
    require => [Exec['npm_install'], Exec['install_pm2']],
  }
}



