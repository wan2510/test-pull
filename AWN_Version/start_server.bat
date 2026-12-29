@echo off
chcp 65001 >nul
title AWN Version 3 Server
cd /d "%~dp0"

echo ===============================
echo   Starting AWN Version 3 Server
echo ===============================

java -Xms128m -Xmx3g -Xss256k ^
 -XX:CompressedClassSpaceSize=128m ^
 -XX:ReservedCodeCacheSize=128m ^
 -XX:CICompilerCount=2 ^
 -cp "lib\mysql-connector-java-5.1.49.jar;AWN_Version.jar;lib\*" ^
 -Duser.dir="%cd%" ^
 nro.server.ServerManager

echo ===============================
echo   Server da dung
echo ===============================
pause
