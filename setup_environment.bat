@echo off
echo ================================================================
echo             HECKTOR Viewer - Environment Setup
echo ================================================================
echo.
echo This script will:
echo 1. Check if Python is installed
echo 2. Create a virtual environment
echo 3. Install all required packages (step by step)
echo.

REM Check if Python is installed
echo Checking Python installation...
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH!
    echo.
    echo Please install Python from: https://www.python.org/downloads/
    echo Make sure to check "Add Python to PATH" during installation
    echo.
    pause
    exit /b 1
)

echo  Python is installed
python --version

REM Create virtual environment
echo.
echo Creating virtual environment...
if exist "hecktor_env" (
    echo Virtual environment already exists. Removing old one...
    rmdir /s /q hecktor_env
)

python -m venv hecktor_env
if errorlevel 1 (
    echo ERROR: Failed to create virtual environment!
    pause
    exit /b 1
)

echo  Virtual environment created

REM Activate virtual environment
echo.
echo Activating virtual environment...
call hecktor_env\Scripts\activate.bat

REM Upgrade pip first (separately)
echo.
echo Step 1: Upgrading pip...
python -m pip install --upgrade pip
if errorlevel 1 (
    echo Warning: Pip upgrade failed, but continuing...
)

REM Install packages one by one to avoid conflicts
echo.
echo Step 2: Installing core packages...
echo Installing NumPy...
pip install numpy
if errorlevel 1 goto :install_error

echo Installing SciPy...
pip install scipy
if errorlevel 1 goto :install_error

echo Installing scikit-image...
pip install scikit-image
if errorlevel 1 goto :install_error

echo Installing SimpleITK...
pip install SimpleITK
if errorlevel 1 goto :install_error

echo.
echo Step 3: Installing GUI packages...
echo Installing PyQt5...
pip install PyQt5
if errorlevel 1 goto :install_error

echo Installing napari (this may take a few minutes)...
pip install napari
if errorlevel 1 goto :install_error

echo.
echo Step 4: Verifying installation...
python -c "import numpy; print(' NumPy works')" 2>nul
if errorlevel 1 echo " NumPy failed"

python -c "import scipy; print(' SciPy works')" 2>nul
if errorlevel 1 echo " SciPy failed"

python -c "import skimage; print(' scikit-image works')" 2>nul
if errorlevel 1 echo " scikit-image failed"

python -c "import SimpleITK; print(' SimpleITK works')" 2>nul
if errorlevel 1 echo " SimpleITK failed"

python -c "import PyQt5; print(' PyQt5 works')" 2>nul
if errorlevel 1 echo " PyQt5 failed"

python -c "import napari; print(' napari works')" 2>nul
if errorlevel 1 echo " napari failed"

echo.
echo ================================================================
echo                      INSTALLATION COMPLETE!  
echo ================================================================
echo.
echo  Virtual environment created: hecktor_env
echo  All required packages installed
echo.
echo 📋 Next steps:
echo 1. Edit 'run_hecktor.bat' to set your data folder path
echo 2. Double-click 'run_hecktor.bat' to start the annotation tool
echo.
echo The virtual environment is located in: %CD%\hecktor_env
echo.
echo If you see any  failed messages above, contact technical support.
echo.
pause
goto :end

:install_error
echo.
echo ERROR: Failed to install packages!
echo.
echo Try these solutions:
echo 1. Close this window and run as administrator:
echo    Right-click setup_environment.bat → "Run as administrator"
echo.
echo 2. Check your internet connection
echo.
echo 3. Try manual installation:
echo    - Open Command Prompt as administrator
echo    - Navigate to this folder
echo    - Run: hecktor_env\Scripts\activate
echo    - Run: pip install numpy scipy scikit-image SimpleITK PyQt5 "napari[all]"
echo.
pause
exit /b 1

:end
echo Setup completed successfully!