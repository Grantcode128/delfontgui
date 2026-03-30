@echo off
set /p enter=Add or remove C:\Windows\Fonts GUI? (A/R)
takeown /f c:\windows\fonts\ 
if "%enter%"=="A" (
ren c:\windows\fonts\desktop1.ini desktop.ini
)
if "%enter%"=="R" (
ren c:\windows\fonts\desktop.ini desktop1.ini
)
icacls "C:\Windows\Fonts" /grant "NT AUTHORITY\SYSTEM":(OI)(CI)F /t
icacls "C:\Windows\Fonts" /setowner "NT SERVICE\TrustedInstaller" /t