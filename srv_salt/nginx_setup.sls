# Bereitstellen der nginx.conf
nginx_configure:
  file.managed:
    - name: C:\nginx\conf\nginx.conf
    - source: salt://nginx/nginx.conf
    - makedirs: True

# Starten des Nginx-Servers
nginx_start:
  cmd.run:
    - name: "C:\\nginx\\nginx.exe"
    - cwd: C:\nginx

