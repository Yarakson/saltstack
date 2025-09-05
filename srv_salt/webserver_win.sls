install_iis:
  win_servermanager.installed:
    - name: Web-Server

install_php:
  chocolatey.installed:
    - name: php

install_mysql:
  cmd.run:
    - name: choco install mysql
    - shell: powershell
    - require:
      - chocolatey: install_php

