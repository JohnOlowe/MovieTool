@echo off
rem MovieTool launcher (Windows).
rem
rem   movietool.bat              start the graphical interface
rem   movietool.bat <command>    run a command line operation
rem   movietool.bat help         list the commands
rem
rem The jar is built automatically on first use when a JDK is available.
setlocal
cd /d "%~dp0"
set "JAR=%~dp0movietool.jar"

rem ------------------------------------------------------------------ find java
set "JAVA="
if defined JAVA_HOME if exist "%JAVA_HOME%\bin\java.exe" set "JAVA=%JAVA_HOME%\bin\java.exe"
if not defined JAVA (
    where java >nul 2>nul && set "JAVA=java"
)
if not defined JAVA (
    echo error: no Java runtime found ^(java^).
    echo Install Java 8 or newer from https://adoptium.net or set JAVA_HOME.
    exit /b 1
)

rem ------------------------------------------------------------- build if needed
if not exist "%JAR%" (
    echo movietool.jar not found, trying to build it...
    if exist "%~dp0build.bat" (
        set SKIP_TESTS=1
        call "%~dp0build.bat"
        set "SKIP_TESTS="
    ) else (
        echo error: movietool.jar is missing and no build.bat was found to create it.
        exit /b 1
    )
)

rem No arguments: launch the window WITHOUT a console attached.
rem javaw.exe is the windowless JVM launcher; only a brief flash of this
rem batch window remains, and movietool-gui.vbs avoids even that.
set "JAVAW="
if defined JAVA_HOME if exist "%JAVA_HOME%\bin\javaw.exe" set "JAVAW=%JAVA_HOME%\bin\javaw.exe"
if not defined JAVAW for %%i in ("%JAVA%") do if exist "%%~dpijavaw.exe" set "JAVAW=%%~dpijavaw.exe"
if not defined JAVAW (
    where javaw >nul 2>nul && set "JAVAW=javaw"
)
if not defined JAVAW set "JAVAW=%JAVA%"
if "%~1"=="" (
    start "" "%JAVAW%" -Dsun.java2d.d3d=false -Dsun.java2d.noddraw=true -Dfile.encoding=UTF-8 -jar "%JAR%"
    endlocal
    exit /b 0
)

"%JAVA%" -Dsun.java2d.d3d=false -Dsun.java2d.noddraw=true -Dfile.encoding=UTF-8 -jar "%JAR%" %*
endlocal
