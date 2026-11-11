$file =$env:LOG_FILE
while ($true) {$cmd = Read-Host -Prompt 'C:\Users\machi>'
    if ($cmd -eq 'exit') { break }
    if ([string]::IsNullOrWhiteSpace($cmd)) { continue }
    
    Add-Content -Path $file -Value "C:\Users\machi> $cmd"
    Invoke-Expression $cmd 2>&1 \vert{} Tee-Object -FilePath$file -Append
}
