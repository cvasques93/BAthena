<# 
.SYNOPSIS
    Build script for BAthena 4-model fork
.DESCRIPTION
    Compiles each model (OldTimes, Pre-RE, RE, Evolutivo) separately
.NOTES
    Requires: CMake 3.13+, Visual Studio 2019/2022 or MinGW
#>

param(
    [Parameter(Mandatory=$false)]
    [ValidateSet('OldTimes', 'Pre-RE', 'RE', 'Evolutivo', 'All')]
    [string]$Model = 'All',
    
    [Parameter(Mandatory=$false)]
    [string]$BuildType = 'Release',
    
    [Parameter(Mandatory=$false)]
    [switch]$Clean,
    
    [Parameter(Mandatory=$false)]
    [switch]$Install,
    
    [Parameter(Mandatory=$false)]
    [string]$InstallPath = '.\install'
)

$ErrorActionPreference = 'Stop'

# Model configurations
$Models = @{
    'OldTimes' = @{
        'SourceDir' = '.\models\oldtimes'
        'BuildDir' = '.\build_oldtimes'
        'CMakeArgs' = '-DPRERE=ON -DPACKETVER=20130000'
        'Description' = 'Classic Pre-Renewal (pre-2010)'
    }
    'Pre-RE' = @{
        'SourceDir' = '.\models\pre-re'
        'BuildDir' = '.\build_pre-re'
        'CMakeArgs' = '-DPRERE=ON -DPACKETVER=20150000'
        'Description' = 'Transitional Pre-Renewal with extended classes'
    }
    'RE' = @{
        'SourceDir' = '.\models\re'
        'BuildDir' = '.\build_re'
        'CMakeArgs' = '-DPACKETVER=20230000'
        'Description' = 'Renewal (modern, 3rd/4th jobs)'
    }
    'Evolutivo' = @{
        'SourceDir' = '.\models\evolutivo'
        'BuildDir' = '.\build_evolutivo'
        'CMakeArgs' = '-DPACKETVER=20230000 -DENABLE_SEASONAL=ON'
        'Description' = 'Evolutionary/Seasonal model'
    }
}

function Build-Model {
    param(
        [string]$ModelName,
        [hashtable]$Config
    )
    
    Write-Host "`n==========================================" -ForegroundColor Cyan
    Write-Host "Building $ModelName - $($Config.Description)" -ForegroundColor Cyan
    Write-Host "==========================================" -ForegroundColor Cyan
    
    $buildDir = $Config.BuildDir
    $sourceDir = $Config.SourceDir
    
    # Clean if requested
    if ($Clean -and (Test-Path $buildDir)) {
        Write-Host "Cleaning $buildDir..." -ForegroundColor Yellow
        Remove-Item -Recurse -Force $buildDir
    }
    
    # Create build directory
    if (-not (Test-Path $buildDir)) {
        New-Item -ItemType Directory -Path $buildDir | Out-Null
    }
    
    # Copy model-specific configs to build directory
    Write-Host "Copying configuration files..." -ForegroundColor Green
    $runtimeDirs = @('conf', 'db', 'npc', 'sql')
    foreach ($dir in $runtimeDirs) {
        $src = Join-Path $sourceDir $dir
        $dst = Join-Path $buildDir $dir
        if (Test-Path $src) {
            if (Test-Path $dst) { Remove-Item -Recurse -Force $dst }
            Copy-Item -Path $src -Destination $dst -Recurse -Force
        }
    }
    
    # Copy root files
    $rootFiles = @('athena-start', 'LICENSE', 'README.md')
    foreach ($file in $rootFiles) {
        $src = Join-Path $PSScriptRoot $file
        $dst = Join-Path $buildDir $file
        if (Test-Path $src) {
            Copy-Item -Path $src -Destination $dst -Force
        }
    }
    
    # Copy DLLs for Windows
    if ($IsWindows) {
        $dlls = @('dbghelp.dll', 'libmysql.dll', 'pcre3.dll', 'zlib1.dll')
        foreach ($dll in $dlls) {
            $src = Join-Path $PSScriptRoot $dll
            $dst = Join-Path $buildDir $dll
            if (Test-Path $src) {
                Copy-Item -Path $src -Destination $dst -Force
            }
        }
    }
    
    # Run CMake
    Write-Host "Running CMake..." -ForegroundColor Green
    $cmakeArgs = $Config.CMakeArgs + " -DCMAKE_BUILD_TYPE=$BuildType"
    if ($Install) {
        $cmakeArgs += " -DINSTALL_TO_PATH=ON -DCMAKE_INSTALL_PREFIX=$InstallPath"
    }
    
    Set-Location $buildDir
    try {
        & cmake $cmakeArgs $PSScriptRoot
        if ($LASTEXITCODE -ne 0) {
            throw "CMake configuration failed for $ModelName"
        }
        
        # Build
        Write-Host "Building..." -ForegroundColor Green
        & cmake --build . --config $BuildType --parallel
        if ($LASTEXITCODE -ne 0) {
            throw "Build failed for $ModelName"
        }
        
        # Install if requested
        if ($Install) {
            Write-Host "Installing..." -ForegroundColor Green
            & cmake --build . --target install --config $BuildType
            if ($LASTEXITCODE -ne 0) {
                throw "Install failed for $ModelName"
            }
        }
        
        Write-Host "`n$ModelName build completed successfully!" -ForegroundColor Green
        
    } finally {
        Set-Location $PSScriptRoot
    }
}

# Main execution
Write-Host "BAthena 4-Model Build Script" -ForegroundColor Cyan
Write-Host "==============================" -ForegroundColor Cyan

if ($Model -eq 'All') {
    foreach ($modelName in $Models.Keys) {
        Build-Model -ModelName $modelName -Config $Models[$modelName]
    }
    Write-Host "`nAll models built successfully!" -ForegroundColor Green
} else {
    if (-not $Models.ContainsKey($Model)) {
        throw "Unknown model: $Model. Valid options: $($Models.Keys -join ', ')"
    }
    Build-Model -ModelName $Model -Config $Models[$Model]
}

Write-Host "`nBuild complete!" -ForegroundColor Cyan