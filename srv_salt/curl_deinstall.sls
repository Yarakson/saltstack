curl-uninstall:
  file.absent:
    - name: 'C:\Program Files\curl-8.11.1_1-win64-mingw'
  win_path.absent:
    - name: 'C:\Program Files\curl-8.11.1_1-win64-mingw\bin'

