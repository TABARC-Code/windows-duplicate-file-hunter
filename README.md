# windows-duplicate-file-hunter
Finds true duplicates by hashing files. It groups by file size first to avoid wasting time hashing everything.  Outputs JSON describing duplicate sets.

# Duplicate File Hunter (PowerShell)

Finds true duplicates by hashing files. It groups by file size first to avoid wasting time hashing everything.

Outputs JSON describing duplicate sets.

## Requirements

- Windows
- PowerShell 5.1 or PowerShell 7+

## Usage

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\Duplicate-File-Hunter.ps1 -Path "C:\Data"
Optional:

powershell
Copy code
.\Duplicate-File-Hunter.ps1 -Path "C:\Data" -HashAlgorithm SHA256
Output
JSON to stdout. Redirect to a file if you want:

powershell
Copy code
.\Duplicate-File-Hunter.ps1 -Path "C:\Data" > dupes.json
css
Copy code
