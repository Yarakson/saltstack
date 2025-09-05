# add_chocolatey_to_path.sls
add_chocolatey_to_path:
  environ.setenv:
    - name: PATH
    - value: 'C:\ProgramData\chocolatey\bin;%PATH%'
    - permanent: True
