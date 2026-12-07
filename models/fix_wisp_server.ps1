# Corrige wisp_server_name e server_name

$files = Get-ChildItem . -Recurse -Filter '*.conf' -File

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $newContent = $content `
        -replace 'wisp_server_name: brAthena', 'wisp_server_name: BAthena' `
        -replace 'server_name: brAthena Brasil', 'server_name: BAthena Brasil'
    
    if ($newContent -ne $content) {
        Set-Content $file.FullName -Value $newContent -Encoding UTF8
        Write-Host "Updated: $($file.Name)"
    }
}

Write-Host 'Done!'