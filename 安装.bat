@echo off
setlocal
cd /d "%~dp0"
title ��Ļ���� - �����Լ�

echo ============================================
echo     ��Ļ����   �����Լ�
echo ============================================
echo.

if not exist "%~dp0python\python.exe" goto external

echo [1/3] �Դ��� Python
"%~dp0python\python.exe" -c "import sys;print('        '+sys.version.split()[0]+'   '+sys.executable)"
if errorlevel 1 goto broken

echo [2/3] �������
"%~dp0python\python.exe" -c "import PIL,numpy,pykakasi,tkinter" 2>nul
if errorlevel 1 goto broken
echo         Pillow / numpy / pykakasi / tkinter  ȫ����λ

echo [3/3] ffmpeg
if exist "%~dp0ffmpeg.exe" (
    echo         �Դ� ffmpeg.exe��û����
) else (
    echo         [����] ȱ ffmpeg.exe����Ƭ��ʧ��
)

echo.
echo ============================================
echo     һ�о�����˫������Ļ����.bat��������
echo ============================================
pause
exit /b 0

:broken
echo.
echo   [X] �Դ��� Python ����ȱ�ļ���ͨ���ǽ�ѹ��������
echo       �����½�ѹһ��������ѹ��������Ҫ��ѹ������ֱ��˫�����С�
echo.
pause
exit /b 1

:external
echo   [ע��] û�ҵ��Դ��� python �ļ��У��Ĳ�ϵͳ Python��
echo.
set "PY="
where py >nul 2>&1
if not errorlevel 1 set "PY=py -3"
if not defined PY (
    where python >nul 2>&1
    if not errorlevel 1 set "PY=python"
)
if not defined PY goto nopython

%PY% -c "import sys;print('       '+sys.version.split()[0]+'  '+sys.executable)"
%PY% -c "import PIL,numpy,pykakasi,tkinter" >nul 2>&1
if errorlevel 1 (
    echo       ȱ���������ڰ�װ����Ҫ������
    %PY% -m pip install pillow numpy pykakasi
    if errorlevel 1 goto pipfail
)
echo       ��������
echo.
echo   ����ȥ˫������Ļ����.bat���ˡ�
pause
exit /b 0

:nopython
echo   ��̨���Լ�û���Դ� python �ļ��У�Ҳûװ Python��
echo   �����½�ѹ������ѹ��������������Ӧ�ô� python �ļ��У���
pause
exit /b 1

:pipfail
echo.
echo   [X] ������װʧ�ܣ�һ�����������⡣���������ԣ����ù��ھ���
echo       python -m pip install pillow numpy pykakasi -i https://pypi.tuna.tsinghua.edu.cn/simple
pause
exit /b 1
