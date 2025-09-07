class lostandfound::mongodb {
  exec { 'install_mongodb':
    command => 'wget -qO - https://www.mongodb.org/static/pgp/server-6.0.asc | apt-key add - && echo "deb [ arch=amd64 ] https://repo.mongodb.org/apt/ubuntu focal/mongodb-org/6.0 multiverse" | tee /etc/apt/sources.list.d/mongodb-org-6.0.list && apt-get update && apt-get install -y mongodb-org',
    unless  => 'which mongod',
  }
  service { 'mongod':
    ensure => running,
    enable => true,
  }
}
