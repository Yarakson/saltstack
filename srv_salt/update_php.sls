update_php:
  cmd.run:
    - name: C:\ProgramData\chocolatey\bin\choco upgrade php -y
    - shell: powershell
    - require:
      - cmd: set_execution_policy

set_execution_policy:
  cmd.run:
    - name: Set-ExecutionPolicy Bypass -Scope Process -Force
    - shell: powershell

