REM switch WiFi
netsh wlan disconnect
netsh wlan connect name="TP-Link_Extender"

REM send file to NKC
tftp -i 192.168.0.100 PUT _out/file.68k

REM switch WiFi back
netsh wlan disconnect
netsh wlan connect name="iJumeirah"