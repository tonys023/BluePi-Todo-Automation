คู่มือการติดตั้งและเริ่มใช้งาน (Setup Guide)โดยใช้ Robot Framework

1. Prerequisite
Python 3.8 
Visual Studio Code (VS Code):install  Extension as "robot Framework Language Server"

2. Installation
Open Terminal

pip install robotframework
pip install robotframework-seleniumlibrary


3. How to Run
Type 1 :
robot -d results BluePi.robot

Type 2 : 
robot -t "TC-01 Add Task Successfully" BluePi.robot

4. Verify result on Report
Open floder results
Open file report.html or  log.html
