@echo off
cd /d C:\Users\27828\Desktop\woork
if exist extracted rmdir /s /q extracted
mkdir extracted
tar -xf "C:\Users\27828\Desktop\以撒\dist\toaru_accelerator_0.4.11 perfect.zip" -C extracted
echo EXITCODE=%errorlevel%
