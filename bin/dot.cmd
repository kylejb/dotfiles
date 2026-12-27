@echo off
rem Runs dot from PowerShell or cmd, using the bash that ships with Git: a bare
rem "bash" can be WSL's.
where git >nul 2>nul || (echo dot needs Git for Windows on PATH. 1>&2 & exit /b 1)
rem One block, so cmd reads it all before dot -u can replace this file.
(
  for /f "delims=" %%G in ('git --exec-path') do "%%G\..\..\..\bin\bash.exe" "%~dp0dot" %*
  call exit /b %%errorlevel%%
)
