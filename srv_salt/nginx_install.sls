# Lade die Nginx-Binärdatei herunter
download_nginx:
  cmd.run:
    - name: |
        powershell -NoProfile -Command "Invoke-WebRequest -Uri 'https://nginx.org/download/nginx-1.24.0.zip' -OutFile 'C:\\nginx.zip'"
    - shell: powershell

# Entpacke die Datei
extract_nginx:
  cmd.run:
    - name: |
        powershell -NoProfile -Command "Expand-Archive -Path 'C:\\nginx.zip' -DestinationPath 'C:\\nginx'; Remove-Item 'C:\\nginx.zip'"
    - shell: powershell

