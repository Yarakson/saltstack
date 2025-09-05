update_pkg_db:
  pkgrepo.managed:
    - refresh: True

install_webserver:
  pkg.installed:
    - pkgs:
      - apache2
      - php
      - php-cli
      - php-mysql
      - mysql-client
      - unzip
      - curl
    - require:
      - pkgrepo: update_pkg_db

enable_apache:
  service.running:
    - name: apache2
    - enable: True
    - require:
      - pkg: install_webserver

configure_firewall:
  cmd.run:
    - name: |
        ufw allow 'Apache'
        ufw enable
    - unless: ufw status | grep -q "Apache"
    - require:
      - pkg: install_webserver
