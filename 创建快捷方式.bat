@echo off
cd /d "%~dp0"
"%~dp0python\python.exe" "%~dp0make_shortcut.py"
if errorlevel 1 goto fail
echo.
echo ���ˣ�������Ӧ���С���Ļ���ߡ��ˡ�
pause
exit /b 0

:fail
echo.
echo ����ʧ�ܣ������������ʾ��
pause
exit /b 1
