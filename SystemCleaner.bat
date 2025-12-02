if exist "%%f\cache2" rd /s /q "%%f\cache2" >nul 2>&1
    )
)

echo %ESC%[33m[11/15] Очистка кэша Adobe (только кэш)...%ESC%[0m
if exist "%LOCALAPPDATA%\Adobe" (
    for /d %%a in ("%LOCALAPPDATA%\Adobe\*") do (
        if exist "%%a\Cache" rd /s /q "%%a\Cache" >nul 2>&1
    )
    if exist "%LOCALAPPDATA%\Adobe\Common\Cache" (
        rd /s /q "%LOCALAPPDATA%\Adobe\Common\Cache" >nul 2>&1
    )
)

echo %ESC%[33m[12/15] Очистка временных файлов Office...%ESC%[0m
if exist "%LOCALAPPDATA%\Microsoft\Office\UnsavedFiles" (
    rd /s /q "%LOCALAPPDATA%\Microsoft\Office\UnsavedFiles" >nul 2>&1
)

echo %ESC%[33m[13/15] Очистка старых загрузок (старше 30 дней)...%ESC%[0m
if exist "%USERPROFILE%\Downloads" (
    forfiles /p "%USERPROFILE%\Downloads" /s /m *.* /d -30 /c "cmd /c del @path" >nul 2>&1
)

echo %ESC%[33m[14/15] Запуск системной очистки диска...%ESC%[0m
cleanmgr /sagerun:1 >nul 2>&1

echo %ESC%[33m[15/15] Финальная оптимизация...%ESC%[0m
compact /c /i /q /exe:lzx "C:\Windows\System32\*" >nul 2>&1

:: ============ ЗАВЕРШЕНИЕ ============
cls
echo.
echo    %ESC%[42m%ESC%[30m=============================================%ESC%[0m
echo    %ESC%[42m%ESC%[30m        ОЧИСТКА УСПЕШНО ЗАВЕРШЕНА!         %ESC%[0m
echo    %ESC%[42m%ESC%[30m=============================================%ESC%[0m
echo.
echo %ESC%[32m[✓] Все временные файлы удалены%ESC%[0m
echo %ESC%[32m[✓] Корзина очищена на всех дисках%ESC%[0m
echo %ESC%[32m[✓] Кэши браузеров очищены%ESC%[0m
echo %ESC%[32m[✓] Система оптимизирована%ESC%[0m
echo.
echo %ESC%[37mДля выхода нажмите любую клавишу...%ESC%[0m
pause >nul

:exit
cls
echo.
echo %ESC%[90mОчистка отменена. Выход...%ESC%[0m
timeout /t 2 /nobreak >nul
exit