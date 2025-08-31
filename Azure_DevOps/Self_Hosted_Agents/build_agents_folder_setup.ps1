# Agent installation zip file location
$zipFile = "<AGENT_INSTALLATION_PACKAGE_PATH>.zip"

# Path where agents needs to be created
$rootPath = "<AGENT_SETUP_FOLDER_PATH>"

# Create root folder if not exists
if (-Not (Test-Path $rootPath)) {
    New-Item -ItemType Directory -Path $rootPath | Out-Null
}

# Add ZipFile assembly once
Add-Type -AssemblyName System.IO.Compression.FileSystem

# Loop through 1 to 3, here 3 agents folder strcutrure will be created
For ($i = 1; $i -le 3; $i++) {
    $folderName = "agent-0$i"
    $destPath = Join-Path -Path $rootPath -ChildPath $folderName

    # Recreate folder if already exists
    if (Test-Path $destPath) {
        Remove-Item -Recurse -Force $destPath
    }
    New-Item -ItemType Directory -Path $destPath | Out-Null

    # Extract contents
    [System.IO.Compression.ZipFile]::ExtractToDirectory($zipFile, $destPath)
    
    Write-Host "Extracted to $destPath"
}
