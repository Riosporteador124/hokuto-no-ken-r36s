@echo off
setlocal
set "disc=%~1"
if not defined disc for /f "delims=" %%I in ('powershell.exe -NoProfile -STA -Command "Add-Type -AssemblyName System.Windows.Forms; $f=New-Object System.Windows.Forms.OpenFileDialog; $f.Filter='Disco de PS2 (*.iso)'+[char]124+'*.iso'; if($f.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK){$f.FileName}"') do set "disc=%%I"
if not defined disc exit /b 1
where py.exe >nul 2>&1
if errorlevel 1 (python "%~dp0hokutonoken\preparar_pc.py" "%disc%") else (py -3 "%~dp0hokutonoken\preparar_pc.py" "%disc%")
pause
