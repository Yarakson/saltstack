
set_execution_policy:
  cmd.run:
    - name: Set-ExecutionPolicy Bypass -Scope Process -Force
    - shell: powershell

download_and_install_chocolatey:
  cmd.run:
    - name: |
        [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    - shell: powershell
    - require:
      - cmd: set_execution_policy
