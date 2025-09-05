# Install Notepad++
install_notepadplus_download:
  cmd.run:
    - name: curl -OsS https://github.com/notepad-plus-plus/notepad-plus-plus/releases/download/v8.7.4/npp.8.7.4.Installer.x64.exe
    - cwd: 'C:\Windows\temp'
    - creates: 'C:\Windows\temp\npp.8.7.4.Installer.x64.exe'

install_notepadplus_install:
  cmd.run:
    - name: 'npp.8.7.4.Installer.x64.exe /S'
    - cwd: 'C:\Windows\temp'
    - creates: 'C:\Program Files\Notepad++\notepad++.exe'
    - require:
      - cmd: install_notepadplus_download

install_notepadplus_cleanup:
  cmd.run:
    - name: del npp.8.7.4.Installer.x64.exe
    - cwd: 'C:\Windows\temp'
    - onlyif:
      - test -e 'C:\Windows\temp\npp.8.7.4.Installer.x64.exe'
    - require:
      - cmd: install_notepadplus_install

