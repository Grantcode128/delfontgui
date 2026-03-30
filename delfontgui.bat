@echo off
set /p enter=Add or remove C:\Windows\Fonts GUI? (A/R)
takeown /f c:\windows\fonts\desktop*.ini /a>>logs.txt
if "%enter%"=="A" (
ren c:\windows\fonts\desktop1.ini desktop.ini>>logs.txt
)
if "%enter%"=="R" (
ren c:\windows\fonts\desktop.ini desktop1.ini>>logs.txt
)
if "%enter%"=="a" (
ren c:\windows\fonts\desktop1.ini desktop.ini>>logs.txt
)
if "%enter%"=="r" (
ren c:\windows\fonts\desktop.ini desktop1.ini>>logs.txt
)
icacls "C:\Windows\Fonts" /reset /t /c /q>>logs.txt
icacls "C:\Windows\Fonts\." /reset /c /q>>logs.txt
timeout /t 9999