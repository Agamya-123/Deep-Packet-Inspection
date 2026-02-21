@echo off
setlocal enabledelayedexpansion

:: ==========================================
:: DPI Engine - All-in-One Execution Script
:: ==========================================

:MENU
cls
echo ==========================================
echo       DPI ENGINE CONTROL CENTER
echo ==========================================
echo 1. Build Engine (Compile with C++17)
echo 2. Generate Test Traffic (Python)
echo 3. Run Analysis (Full Report)
echo 4. Block YouTube (Example Action)
echo 5. Block Malicious IP (192.168.1.50)
echo 6. Open Last Output in Wireshark
echo 7. Run Professional Packet Analyzer (Text View)
echo 8. Exit
echo ==========================================
set /p choice="Select an option (1-8): "

if "%choice%"=="1" goto BUILD
if "%choice%"=="2" goto GEN_DATA
if "%choice%"=="3" goto RUN_BASIC
if "%choice%"=="4" goto BLOCK_YT
if "%choice%"=="5" goto BLOCK_IP
if "%choice%"=="6" goto WIRESHARK
if "%choice%"=="7" goto ANALYZER
if "%choice%"=="8" goto EXIT

:BUILD
echo.
echo [Action] Building DPI Engine...
g++ -std=c++17 -O2 -I include -o dpi_system.exe src/dpi_mt.cpp src/pcap_reader.cpp src/packet_parser.cpp src/sni_extractor.cpp src/types.cpp
if %errorlevel% equ 0 (
    echo [Success] dpi_system.exe created!
) else (
    echo [Error] Build failed. Make sure MSYS2 is in your PATH.
)
pause
goto MENU

:GEN_DATA
echo.
echo [Action] Generating test traffic...
python generate_test_pcap.py
pause
goto MENU

:RUN_BASIC
echo.
echo [Action] Running Full DPI Analysis...
.\dpi_system.exe test_dpi.pcap output.pcap
echo.
echo [Info] Analysis complete. Created output.pcap
pause
goto MENU

:BLOCK_YT
echo.
echo [Action] Running DPI with YouTube Blocked...
.\dpi_system.exe test_dpi.pcap output.pcap --block-app YouTube
pause
goto MENU

:BLOCK_IP
echo.
echo [Action] Blocking IP 192.168.1.50...
.\dpi_system.exe test_dpi.pcap output.pcap --block-ip 192.168.1.50
pause
goto MENU

:WIRESHARK
echo.
echo [Action] Opening output.pcap in Wireshark...
start "" "output.pcap"
goto MENU

:ANALYZER
echo.
echo [Action] Opening Text-based Packet Analyzer...
.\packet_analyzer.exe output.pcap
pause
goto MENU

:EXIT
echo Goodbye!
exit
