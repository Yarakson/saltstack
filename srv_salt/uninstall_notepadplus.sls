uninstall_notepadpp_windows:
  cmd.run:
    - name: |
        $app = Get-ItemProperty 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*', 
                                'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*' |
               Where-Object { $_.DisplayName -like '*Notepad++*' }
        if ($app) {
            Start-Process -FilePath $app.UninstallString -ArgumentList '/S' -NoNewWindow -Wait
        } else {
            Write-Output "Notepad++ is not installed on this system."
        }
    - shell: powershell
