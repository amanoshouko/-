@echo off
setlocal
cd /d "%~dp0"

rem ��������Ŀ�Դ��� Python�������µ��Բ��ð�װ�κζ���
if exist "%~dp0python\pythonw.exe" (
    start "" "%~dp0python\pythonw.exe" "%~dp0gui.py" %*
    exit /b 0
)

rem �Դ���û�ˣ��˻�ϵͳ��� Python
set "PYW="
if exist "E:\python\pythonw.exe" set "PYW=E:\python\pythonw.exe"
if not defined PYW for %%P in (pythonw.exe) do if not "%%~$PATH:P"=="" set "PYW=%%~$PATH:P"
if not defined PYW goto nopyw
start "" "%PYW%" "%~dp0gui.py" %*
exit /b 0

:nopyw
echo.
echo   û�ҵ� Python��
echo   ��ĿӦ���Դ� python\ �ļ��У�����������ˣ�˵����ѹ��������
echo.
pause
exit /b 1
