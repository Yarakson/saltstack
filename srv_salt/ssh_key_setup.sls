# Lade den öffentlichen Schlüssel von der URL herunter
download_public_key:
  cmd.run:
    - name: |
        powershell -NoProfile -Command "Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/Yarakson/publickey/main/id_rsa.pub' -OutFile 'C:\\Users\\Administrator\\.ssh\\authorized_keys'"
    - shell: powershell
    - creates: C:\Users\Administrator\.ssh\authorized_keys

# Sicherstellen, dass das Verzeichnis existiert
create_ssh_directory:
  file.directory:
    - name: C:\Users\Administrator\.ssh
    - makedirs: True

# Setze die richtigen Berechtigungen für die Datei
set_permissions:
  cmd.run:
    - name: |
        icacls "C:\\Users\\Administrator\\.ssh\\authorized_keys" /grant "Administrator:(F)" /inheritance:r

