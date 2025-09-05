# Install curl for Windows
curl-install:
  archive.extracted:
    - name: 'C:\Program Files\'
    - source: https://curl.se/windows/dl-8.11.1_1/curl-8.11.1_1-win64-mingw.zip
    - source_hash: sha256=75a8260d2ba51aa396a540d761e57e6fe0d5c0d5377d6af8c9de3efb639851b2
    - if_missing: 'C:\Program Files\curl-8.11.1_1-win64-mingw'

curl-path:
  win_path.exists:
    - name: 'C:\Program Files\curl-8.11.1_1-win64-mingw\bin'

