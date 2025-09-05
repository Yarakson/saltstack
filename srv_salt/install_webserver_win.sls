install_nginx:
  cmd.run:
    - name: |
        powershell -NoProfile -Command "Invoke-WebRequest -Uri 'https://nginx.org/download/nginx-1.24.0.zip' -OutFile 'C:\\nginx.zip'; Expand-Archive -Path 'C:\\nginx.zip' -DestinationPath 'C:\\nginx'; Remove-Item 'C:\\nginx.zip'"
    - shell: powershell

install_php:
  cmd.run:
    - name: |
        powershell -NoProfile -Command "Invoke-WebRequest -Uri 'https://windows.php.net/downloads/releases/php-8.2.12-Win32-vs16-x64.zip' -OutFile 'C:\\php.zip'; Expand-Archive -Path 'C:\\php.zip' -DestinationPath 'C:\\php'; Remove-Item 'C:\\php.zip'"
    - shell: powershell

install_mariadb:
  cmd.run:
    - name: |
        powershell -NoProfile -Command "Invoke-WebRequest -Uri 'https://downloads.mariadb.org/f/mariadb-10.11.5/winx64-packages/mariadb-10.11.5-winx64.msi' -OutFile 'C:\\mariadb.msi'; Start-Process -FilePath 'C:\\mariadb.msi' -ArgumentList '/quiet' -Wait; Remove-Item 'C:\\mariadb.msi'"
    - shell: powershell

