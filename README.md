# HECKTOR Annotation Tool - How to Start Annotating

## 🎯 **For Users: Quick Start Guide**

## 🔄 **Important: First Time Setup**

### **The Flow Should Be:**

1. **PYTHON INSTALLATION ONE TIME ONLY** : Install python for [64bit](https://www.python.org/ftp/python/3.9.13/python-3.9.13-amd64.exe) or [32bit](https://www.python.org/ftp/python/3.9.13/python-3.9.13.exe) depending on device and Tick the add Python to PATH box during installation
2. **FIRST TIME ONLY** : Run `setup_environment.bat` **once** (creates virtual environment + installs packages)
3. **OPTIONAL** : Run `check_installation.bat` to check environment is ready
4. **DATA PATH CHANGE (When Needed):** Change DATA_FOLDER in `run_hecktor.bat`
5. **EVERY TIME AFTER** : Run `run_hecktor.bat` (activates environment + runs tool)

## 🚀 **Step 1: Open the Tool Folder**

1. Find the folder you received (named `HECKTOR_Annotation_Tool`)
2. **Double-click** to open it

## 📂 **Step 2: Check What's in the Tool Folder**

You should see these important files:

* **`setup_environment.bat`** ← Run this ONCE for first-time setup
* **`run_hecktor.bat`** ← Double-click this EVERY TIME to start the tool
* **`hecktor_viewer.py`** ← Main program (no edits required, leave as is)
* Other technical files (you can ignore these)

## 📂 **Step 3: Locate Your Data**

1. Find where your medical data is stored on your computer
2. Your data should contain files like:
   * `patient001__CT.nii.gz`
   * `patient001__PT.nii.gz`
   * A `labels/` folder

## 🔧 **Step 4: First Time Setup (Do This Once)**

1. In the tool folder, find: **`setup_environment.bat`**
2. **Right-click** and select **"Run as administrator"** (recommended)
3. **Wait** for it to complete (5-10 minutes) - it will install all required software
4. You should see "Installation Complete!" or "SUCCESS!" at the end
5. **Close** the window

## ⚙️ **Step 4: Set Your Data Path (One Time Only)**

1. In the tool folder, find the file: **`run_hecktor.bat`**
2. **Right-click** on it and select **"Edit"**
3. Look for this line:

   ```
   set DATA_FOLDER="C:\Data"
   ```
4. Change it to point to YOUR data folder:

   **Example:**

   ```
   set DATA_FOLDER="C:\Data\"
   ```
5. **Save** the file (Ctrl+S) and close

## 🏥 **Step 5: Start Annotating (Every Time You Want to Use the Tool)**

1. **Double-click** on **`run_hecktor.bat`**
2. Wait a moment for the tool to load
3. Enter your **Annotator ID** when prompted (e.g., your initials or ID number)
4. Click **"Start Annotation"**

## 🖱️ **Step 6: Using the Annotation Tool**

### **Interface Overview:**

* **Left side** : Medical images (CT and PET scans)
* **Right side** : Tool controls and instructions

### **Basic Workflow:**

1. **Review the images** - Look at both CT and PET scans
2. **Select the Paint tool** from the right panel
3. **Choose label 1** for Primary Tumor (GTVp)
4. **Draw on key slices** where you see the tumor
5. **Choose label 2** for Lymph Nodes (GTVn)
6. **Draw lymph nodes** on relevant slices
7. **Use "Smart Interpolate"** to fill between slices
8. **Use "Clean Up"** to refine the segmentation
9. **Click "Save Segmentation"** when done

### **Navigation:**

* **Mouse wheel** : Scroll through slices
* **Left/Right arrows** : Previous/Next patient
* **Zoom** : Ctrl + mouse wheel

## 💾 **Step 7: Saving Your Work**

1. Click **"Save Segmentation"** button (right panel)
2. Your work is automatically saved with your annotator ID
3. Use **"Next Patient"** to move to the next case

## 📊 **Step 8: Track Your Progress**

* The progress bar shows how many patients you've completed
* Completed patients will show a ✓ checkmark

---

## 🆘 **If You Have Problems:**

### **"Python is not recognized" or similar error**

* Python needs to be installed

### **"Data folder not found"**

* Check that you edited the data path correctly in Step 3
* Make sure your data folder actually exists

### **Tool won't start**

* Try right-clicking `run_hecktor.bat` and selecting "Run as administrator"

### **Can't see images clearly**

* Adjust the contrast using the controls in the viewer
* Try toggling the PET overlay on/off

---

## 📋 **Annotation Guidelines Reminder:**

### **Label 1 - Primary Tumor (GTVp):**

* Include entire morphologic abnormality on CT
* Include hypermetabolic volume on PET
* Exclude nearby lymph nodes

### **Label 2 - Lymph Nodes (GTVn):**

* Criteria: SUV>2.5 OR diameter ≥1cm
* Include morphologic lymphadenopathy
* Must be separated from primary tumor
