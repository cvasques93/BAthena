# Renomeia referências de brAthena para BAthena nos arquivos de configuração

$scriptDir = Split-Path $MyInvocation.MyCommand.Path
$rootDir = Join-Path $scriptDir '..\..\models'
$files = Get-ChildItem $rootDir -Recurse -Filter '*.conf' -File

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $newContent = $content `
        -replace 'brAthena Brasil', 'BAthena Brasil' `
        -replace 'brAthena -', 'BAthena -' `
        -replace '// Tradução: brAthena Brasil', '// Tradução: BAthena Brasil' `
        -replace '# brAthena Seasonal', '# BAthena Seasonal' `
        -replace '// brAthena Feature', '// BAthena Feature' `
        -replace '// brAthena Brasil', '// BAthena Brasil'
    
    if ($newContent -ne $content) {
        Set-Content $file.FullName -Value $newContent -Encoding UTF8
        Write-Host "Updated: $($file.Name)"
    }
}

Write-Host 'Done!'