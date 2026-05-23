@echo off
echo Creating project directory structure...

:: Core configurations and documents
mkdir ".mddocs"
mkdir ".vscode"
mkdir ".vsix"
mkdir "config"
mkdir "coverage"
mkdir "docs"
mkdir "dist"
mkdir "node_modules"
mkdir "scripts"
mkdir "test-fixture"

:: Cucumber testing framework structures
mkdir "features"
mkdir "features\step_definitions"
mkdir "features\support"
mkdir "features\support\page_objects"

:: VS Code extension source layout
mkdir "src"
mkdir "src\class"
mkdir "src\data"
mkdir "src\flows"
mkdir "src\menus"
mkdir "src\svcs"

echo Directories created successfully!
pause
