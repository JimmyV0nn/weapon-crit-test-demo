@echo off
echo ========================================
echo   Running Weapon Crit Test Suite
echo ========================================

"C:\Program Files\Epic Games\UE_5.8\Engine\Binaries\Win64\UnrealEditor-Cmd.exe" "C:\Users\jimmy\Documents\Unreal Projects\CritSystemTestDemo\CritSystemTestDemo.uproject" -ExecCmds="Automation RunTests FT_Weapon_NeverCrit+FT_Weapon_AlwaysCrit+FT_Weapon_CritRateDistribution;Quit" -ReportExportPath="C:\Users\jimmy\Documents\Unreal Projects\CritSystemTestDemo\TestReport" -unattended -nullrhi -nosplash -log

echo ========================================
echo   Test run finished. Exit code: %ERRORLEVEL%
echo ========================================
pause