@echo off
echo Starting HECKTOR Annotation Tool...
echo.

REM Set your data folder path here
set DATA_FOLDER=".\HECKTOR_Sample_Data"

REM Check if virtual environment exists
if not exist "hecktor_env\Scripts\activate.bat" (
    echo Error: Virtual environment not found!
    echo Please run 'setup_environment.bat' first to set up the environment.
    echo.
    pause
    exit /b 1
)

REM Check if data folder exists
if not exist %DATA_FOLDER% (
    echo Error: Data folder %DATA_FOLDER% does not exist!
    echo Please edit this script and set the correct DATA_FOLDER path.
    echo.
    pause
    exit /b 1
)

REM Check if main script exists
if not exist "hecktor_viewer.py" (
    echo Error: hecktor_viewer.py not found!
    echo Make sure this launcher is in the same folder as the Python script.
    echo.
    pause
    exit /b 1
)

REM Activate virtual environment
echo Activating virtual environment...
call hecktor_env\Scripts\activate.bat

REM Run the HECKTOR viewer
echo Loading HECKTOR Viewer with data from: %DATA_FOLDER%
echo.
python hecktor_viewer.py --data %DATA_FOLDER%

REM Keep window open if there's an error
if errorlevel 1 (
    echo.
    echo An error occurred. Press any key to close.
    pause
)